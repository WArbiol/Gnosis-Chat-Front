import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';
import 'package:gnosis_chat/core/l10n/l10n_extensions.dart';
import 'package:gnosis_chat/core/l10n/locale_provider.dart';
import 'package:gnosis_chat/features/chat/domain/conversation_entity.dart';
import 'package:gnosis_chat/features/chat/domain/message_entity.dart';
import 'package:http/http.dart' as http;
import 'package:gnosis_chat/services/api/streaming_client.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
class ConversationRemoteSource {
  ConversationRemoteSource(this._dio);

  final Dio _dio;
  http.Client? _activeStreamingClient;

  void cancelActiveStream() {
    _activeStreamingClient?.close();
    _activeStreamingClient = null;
  }

  Future<List<ConversationEntity>> listConversations({
    int limit = 20,
    String? cursor,
  }) async {
    final response = await _dio.get(
      'conversations',
      queryParameters: {'limit': limit, 'cursor': cursor},
    );

    final data = response.data['data'] as List;
    return data.map((e) => ConversationEntity.fromJson(e)).toList();
  }

  Future<ConversationEntity> createConversation(String title) async {
    final response = await _dio.post('conversations', data: {'title': title});
    return ConversationEntity.fromJson(response.data);
  }

  Future<ConversationEntity> getConversation(String id) async {
    final response = await _dio.get('conversations/$id');
    return ConversationEntity.fromJson(response.data);
  }

  Future<void> deleteConversation(String id) async {
    await _dio.delete('conversations/$id');
  }

  Future<ConversationEntity> updateConversation(
    String id, {
    String? title,
    bool? isPinned,
  }) async {
    final payload = <String, dynamic>{};
    if (title != null) payload['title'] = title;
    if (isPinned != null) payload['is_pinned'] = isPinned;

    final response = await _dio.patch(
      'conversations/$id',
      data: payload,
    );
    return ConversationEntity.fromJson(response.data);
  }

  Future<MessageEntity> sendMessage(
    String conversationId,
    String query, {
    Map<String, dynamic>? uiFilters,
    void Function(String agent, String message)? onStatusUpdate,
    void Function(List<CitationEntity> sources)? onSources,
    void Function(String token)? onToken,
  }) async {
    final baseUrl = _dio.options.baseUrl;
    final url = Uri.parse('${baseUrl}chat/ask');
    
    var session = Supabase.instance.client.auth.currentSession;
    if (session != null) {
      final nowSeconds = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final expiresAt = session.expiresAt;
      if (session.isExpired || (expiresAt != null && expiresAt - nowSeconds < 60)) {
        try {
          final refreshed = await Supabase.instance.client.auth.refreshSession();
          session = refreshed.session ?? session;
        } catch (_) {}
      }
    }
    final token = session?.accessToken;
    
    final request = http.Request('POST', url)
      ..persistentConnection = false;
    request.headers['Accept'] = 'text/event-stream';
    request.headers['Content-Type'] = 'application/json';
    request.headers['Accept-Language'] =
        resolveCurrentEffectiveLocale().languageCode;
    request.headers['X-Citation-Format'] = 'inline-v1';
    if (token != null) {
      request.headers['Authorization'] = 'Bearer $token';
    }
    
    request.body = jsonEncode({
      'conversation_id': conversationId,
      'query': query,
      'ui_filters': ?uiFilters,
    });

    cancelActiveStream();
    final client = getStreamingHttpClient();
    _activeStreamingClient = client;

    try {
      final l10n = lookupCurrentLocalizations();
      final response = await client.send(request).timeout(
        const Duration(seconds: 40),
        onTimeout: () {
          throw DioException(
            requestOptions: RequestOptions(path: url.toString()),
            message: l10n.serverTimeoutError,
          );
        },
      );

      if (response.statusCode != 200) {
        throw DioException(
          requestOptions: RequestOptions(
            path: url.toString(),
            extra: const {'isServerError': true},
          ),
          message: l10n.serverConnectStatusError(response.statusCode),
        );
      }

    String buffer = '';
    Map<String, dynamic>? finalData;

    final stringStream = response.stream.transform(utf8.decoder).timeout(
      const Duration(seconds: 25),
      onTimeout: (sink) {
        sink.addError(
          DioException(
            requestOptions: RequestOptions(path: 'chat/ask'),
            message: l10n.serverTimeoutError,
          ),
        );
        sink.close();
      },
    );

    await for (final chunk in stringStream) {
      buffer += chunk;
      while (buffer.contains('\n\n')) {
        final index = buffer.indexOf('\n\n');
        final block = buffer.substring(0, index);
        buffer = buffer.substring(index + 2);

        if (block.trim().isEmpty) continue;
        final lines = block.split('\n');
        String? eventType;
        String? dataContent;

        for (final line in lines) {
          if (line.startsWith('event:')) {
            eventType = line.substring(6).trim();
          } else if (line.startsWith('data:')) {
            dataContent = line.substring(5).trim();
          }
        }

        if (eventType == 'status' && dataContent != null) {
          try {
            final statusJson = jsonDecode(dataContent) as Map<String, dynamic>;
            final agent = statusJson['agent'] as String? ?? 'orchestrator';
            final msg = statusJson['message'] as String? ?? 'Processando...';
            debugPrint('SSE STATUS RECEIVED: $agent => $msg');
            onStatusUpdate?.call(agent, msg);
          } catch (e) {
            debugPrint('SSE STATUS ERROR: $e');
          }
        } else if (eventType == 'sources' && dataContent != null) {
          try {
            final sourcesJson = jsonDecode(dataContent) as Map<String, dynamic>;
            final rawSources = sourcesJson['citations'] as List? ?? [];
            final parsedSources = _parseCitations(rawSources);
            if (parsedSources.isNotEmpty) {
              onSources?.call(parsedSources);
            }
          } catch (e) {
            debugPrint('SSE SOURCES ERROR: $e');
          }
        } else if (eventType == 'token' && dataContent != null) {
          try {
            final tokenJson = jsonDecode(dataContent) as Map<String, dynamic>;
            final tokenText = tokenJson['text'] as String? ?? '';
            if (tokenText.isNotEmpty) {
              onToken?.call(tokenText);
            }
          } catch (e) {
            debugPrint('SSE TOKEN ERROR: $e');
          }
        } else if (eventType == 'final' && dataContent != null) {
          finalData = jsonDecode(dataContent) as Map<String, dynamic>;
        } else if (eventType == 'error' && dataContent != null) {
          final errJson = jsonDecode(dataContent) as Map<String, dynamic>;
          final errCode = errJson['code'] as String?;
          final errMsg = switch (errCode) {
            'PAYMENT_REQUIRED' => 'PAYMENT_REQUIRED: ${errJson['message'] ?? l10n.freeLimitMessage}',
            'AI_OVERLOADED' => l10n.aiOverloadedError,
            _ => errJson['message'] as String? ?? l10n.agentProcessingError,
          };
          throw DioException(
            requestOptions: RequestOptions(
              path: 'chat/ask',
              extra: const {'isServerError': true},
            ),
            message: errMsg,
          );
        }
      }
    }

    if (finalData == null) {
      throw DioException(
        requestOptions: RequestOptions(path: 'chat/ask'),
        message: l10n.agentStreamIncompleteError,
      );
    }

    final isHil = finalData['is_hil'] as bool? ?? false;
    var content = finalData['answer'] as String? ?? '';
    if (content.startsWith('PAUSE_HIL: ')) {
      content = content.replaceFirst('PAUSE_HIL: ', '');
    }

    final recap = finalData['recap'] as String? ?? '';
    if (recap.isNotEmpty && !isHil) {
      content += '\n\n> $recap';
    }
    
    final citationsList = finalData['citations'] as List? ?? [];
    final citations = _parseCitations(citationsList);

    final rawFollowups = finalData['suggested_followups'] as List? ?? [];
    final suggestedFollowups = rawFollowups.map((e) => e.toString()).toList();

    return MessageEntity(
      id: finalData['message_id'] ?? const Uuid().v4(),
      content: content,
      role: MessageRole.assistant,
      timestamp: DateTime.now(),
      citations: citations,
      suggestedFollowups: suggestedFollowups,
      route: finalData['route'] ?? (isHil ? 'ASK_USER' : 'RAG'),
    );
    } finally {
      if (_activeStreamingClient == client) {
        _activeStreamingClient = null;
      }
      client.close();
    }
  }

  List<CitationEntity> _parseCitations(List rawList) {
    return rawList.map((e) {
      final map = e as Map<String, dynamic>;
      return CitationEntity(
        id: map['id']?.toString() ?? '',
        pdfName: map['pdf_name'] ?? map['book_name'] ?? 'N/A',
        page: (map['page'] as num?)?.toInt() ?? 0,
        snippet: map['snippet'] as String? ?? '',
      );
    }).toList();
  }

  Future<List<Map<String, dynamic>>> getPdfCatalog() async {
    final response = await _dio.get('pdfs/catalog');
    final data = response.data as List;
    return data.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  Future<void> warmupServer() async {
    try {
      final baseUrl = _dio.options.baseUrl;
      final rootUrl = baseUrl.endsWith('/api/v1/')
          ? baseUrl.replaceAll('/api/v1/', '/health')
          : '${baseUrl}health';
      await _dio.get(
        rootUrl,
        options: Options(
          receiveTimeout: const Duration(seconds: 4),
        ),
      );
    } catch (_) {
      // Warmup is strictly best-effort and silent
    }
  }
}
