import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gnosis_chat/features/chat/data/conversation_remote_source.dart';
import 'package:gnosis_chat/features/chat/domain/conversation_entity.dart';
import 'package:gnosis_chat/features/chat/domain/message_entity.dart';
import 'package:gnosis_chat/features/chat/presentation/conversation_provider.dart';
import 'package:uuid/uuid.dart';

class ActiveFilters {
  const ActiveFilters({
    this.books = const [],
    this.authors = const [],
    this.chamberLevels = const [1, 2],
  });

  final List<String> books;
  final List<String> authors;
  final List<int> chamberLevels;

  bool get isEmpty => books.isEmpty && authors.isEmpty && chamberLevels.length == 2;

  ActiveFilters copyWith({
    List<String>? books,
    List<String>? authors,
    List<int>? chamberLevels,
  }) {
    return ActiveFilters(
      books: books ?? this.books,
      authors: authors ?? this.authors,
      chamberLevels: chamberLevels ?? this.chamberLevels,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (books.isNotEmpty) 'books': books,
      if (authors.isNotEmpty) 'authors': authors,
      'chamber_levels': chamberLevels,
    };
  }
}

final activeFiltersProvider = StateProvider<ActiveFilters>((ref) => const ActiveFilters());

final pdfCatalogProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final repo = ref.watch(conversationRemoteSourceProvider);
  return repo.getPdfCatalog();
});

final chatProvider =
    StateNotifierProvider<ChatNotifier, AsyncValue<List<MessageEntity>>>((ref) {
      final repo = ref.watch(conversationRemoteSourceProvider);
      return ChatNotifier(repo, ref);
    });

/// Tracks which conversation ID is currently generating an AI response (null if none).
final loadingConversationIdProvider = StateProvider<String?>((ref) => null);

/// Tracks the current agent status code (e.g. 'orchestrator', 'researcher', 'writer')
/// displayed during loading; translated in UI via [AppLocalizationsHelpers.agentStatusLabel].
final agentStatusProvider = StateProvider<String?>((ref) => null);

const _uuid = Uuid();

class ChatNotifier extends StateNotifier<AsyncValue<List<MessageEntity>>> {
  ChatNotifier(
    this._repo,
    this._ref, {
    Duration recoveryPollInterval = const Duration(seconds: 2),
    int maxRecoveryAttempts = 6,
  })  : _recoveryPollInterval = recoveryPollInterval,
        _maxRecoveryAttempts = maxRecoveryAttempts,
        super(const AsyncValue.data([]));

  final ConversationRemoteSource _repo;
  final Ref _ref;
  final Duration _recoveryPollInterval;
  final int _maxRecoveryAttempts;

  static bool _isExplicitServerError(Object error) {
    if (error is DioException &&
        error.requestOptions.extra['isServerError'] == true) {
      return true;
    }
    final errStr = error.toString();
    return errStr.contains('PAYMENT_REQUIRED') ||
        errStr.contains('LIMIT_EXCEEDED');
  }

  Future<bool> _tryRecoverAfterStreamDrop({
    required String conversationId,
    required List<MessageEntity> previousMessages,
    required MessageEntity userMsg,
    required ConversationNotifier convNotifier,
  }) async {
    var sawSavedUserMessage = false;

    for (var attempt = 0; attempt <= _maxRecoveryAttempts; attempt++) {
      if (attempt > 0) {
        await Future<void>.delayed(_recoveryPollInterval);
      }

      final fullConv = await _repo
          .getConversation(conversationId)
          .then<ConversationEntity?>((c) => c)
          .catchError((_) => null);

      if (fullConv == null) {
        return false;
      }

      if (fullConv.messages.length <= previousMessages.length) {
        return false;
      }

      if (fullConv.messages.last.role == MessageRole.assistant) {
        if (_ref.read(conversationProvider).activeId == conversationId) {
          state = AsyncValue.data(fullConv.messages);
        }
        convNotifier.syncMessagesForId(conversationId, fullConv.messages);
        debugPrint('CHAT: Recovered saved assistant response after stream drop.');
        return true;
      }

      sawSavedUserMessage = true;
      if (_ref.read(conversationProvider).activeId != conversationId) {
        return true;
      }
    }

    if (sawSavedUserMessage) {
      final pendingMessages = [...previousMessages, userMsg];
      if (_ref.read(conversationProvider).activeId == conversationId) {
        state = AsyncValue.data(pendingMessages);
      }
      convNotifier.syncMessagesForId(conversationId, pendingMessages);
      convNotifier.resumePollingFor(conversationId);
      debugPrint('CHAT: Backend still generating after stream drop; handed off to polling.');
      return true;
    }

    return false;
  }

  void cancelActiveStream() {
    _repo.cancelActiveStream();
  }

  Future<void> ask(String query) async {
    // 1. Optimistic UI update for user message IMMEDIATELY
    final userMsg = MessageEntity(
      id: _uuid.v4(),
      content: query,
      role: MessageRole.user,
      timestamp: DateTime.now(),
    );

    final currentMessages = state.valueOrNull ?? [];
    state = AsyncValue.data([...currentMessages, userMsg]);

    final convNotifier = _ref.read(conversationProvider.notifier);
    var activeId = _ref.read(conversationProvider).activeId;
    final isNewConversation = activeId == null;

    if (activeId != null) {
      convNotifier.syncMessages([...currentMessages, userMsg]);
      _ref.read(loadingConversationIdProvider.notifier).state = activeId;
    } else {
      _ref.read(loadingConversationIdProvider.notifier).state = 'NEW_CONV'; // Show loading while creating
    }

    _ref.read(agentStatusProvider.notifier).state = 'orchestrator';

    try {
      if (activeId == null) {
        debugPrint('CHAT: Creating new conversation...');
        await convNotifier.createConversation();
        activeId = _ref.read(conversationProvider).activeId;
        debugPrint('CHAT: Active ID: $activeId');
        if (activeId == null) {
          state = AsyncValue.data(currentMessages);
          _ref.read(loadingConversationIdProvider.notifier).state = null;
          _ref.read(agentStatusProvider.notifier).state = null;
          return; // creation failed
        }
        convNotifier.syncMessages([...currentMessages, userMsg]);
        _ref.read(loadingConversationIdProvider.notifier).state = activeId;
      }
      // 2. Network call to /ask (persists both user and AI message)
      debugPrint('CHAT: Sending message...');
      final activeFilters = _ref.read(activeFiltersProvider);
      final uiFilters = activeFilters.isEmpty ? null : activeFilters.toJson();
      
      String streamingContent = '';
      List<CitationEntity> streamingCitations = const [];
      final streamingMsgId = _uuid.v4();

      final aiMessage = await _repo.sendMessage(
        activeId,
        query,
        uiFilters: uiFilters,
        onStatusUpdate: (agent, msg) {
          _ref.read(agentStatusProvider.notifier).state = agent;
          if (agent == 'writer') {
            final hadStreamingContent = streamingContent.isNotEmpty;
            streamingContent = ''; // clear buffer if rewrites or mid-stream fallback happen (preserve streamingCitations)
            if (hadStreamingContent) {
              final currentActiveId = _ref.read(conversationProvider).activeId;
              if (currentActiveId == activeId) {
                state = AsyncValue.data([...currentMessages, userMsg]);
              }
            }
          }
        },
        onSources: (sources) {
          streamingCitations = sources;
        },
        onToken: (tokenText) {
          streamingContent += tokenText;
          final currentActiveId = _ref.read(conversationProvider).activeId;
          if (currentActiveId == activeId) {
            final streamingMsg = MessageEntity(
              id: streamingMsgId,
              content: streamingContent,
              role: MessageRole.assistant,
              timestamp: DateTime.now(),
              citations: streamingCitations,
            );
            state = AsyncValue.data([...currentMessages, userMsg, streamingMsg]);
          }
        },
      );
      debugPrint('CHAT: SUCCESS.');

      // 3. Update UI only if the user hasn't switched conversations while waiting
      final nextMessages = [...currentMessages, userMsg, aiMessage];
      final currentActiveId = _ref.read(conversationProvider).activeId;
      if (currentActiveId == activeId) {
        state = AsyncValue.data(nextMessages);
      }
      convNotifier.syncMessagesForId(activeId, nextMessages);
    } catch (e, stack) {
      if (e.toString().contains('Request canceled: Client closed') ||
          e.toString().contains('SocketException: Connection closed') ||
          e.toString().contains('ClientException: Connection closed')) {
        debugPrint('CHAT: Stream was cancelled by the user switching conversations.');
        return; // Suppress the error and do not rethrow
      }
      if (activeId != null && !_isExplicitServerError(e)) {
        final recovered = await _tryRecoverAfterStreamDrop(
          conversationId: activeId,
          previousMessages: currentMessages,
          userMsg: userMsg,
          convNotifier: convNotifier,
        );
        if (recovered) {
          return;
        }
      }

      debugPrint('CHAT: Error sending message: $e');
      debugPrint('$stack');
      final currentActiveId = _ref.read(conversationProvider).activeId;
      if (currentActiveId == activeId) {
        state = AsyncValue.data(currentMessages);
      }
      if (activeId != null) {
        if (isNewConversation) {
          // If message failed on a newly created conversation, clean it up completely so no phantom empty chat is saved
          await convNotifier.deleteConversation(activeId);
        } else {
          convNotifier.syncMessagesForId(activeId, currentMessages);
        }
      }
      rethrow;
    } finally {
      // Clear typing indicator & status for this conversation
      final currentLoadingState = _ref.read(loadingConversationIdProvider);
      if (currentLoadingState == activeId || currentLoadingState == 'NEW_CONV') {
        _ref.read(loadingConversationIdProvider.notifier).state = null;
        _ref.read(agentStatusProvider.notifier).state = null;
      }
    }
  }

  void clearHistory() => state = const AsyncValue.data([]);

  void setLoadingState() => state = const AsyncValue.loading();

  void setErrorState(Object error, StackTrace stackTrace) =>
      state = AsyncValue.error(error, stackTrace);

  void loadMessages(List<MessageEntity> messages) {
    final isLoading = _ref.read(loadingConversationIdProvider) != null;
    if (isLoading) {
      return; // Do not overwrite optimistic loading state while generating response
    }
    final current = state.valueOrNull;
    if (current != null && _areMessageListsEqual(current, messages)) {
      return; // Skip duplicate state updates to prevent UI flicker
    }
    state = AsyncValue.data(List.of(messages));
  }

  bool _areMessageListsEqual(List<MessageEntity> a, List<MessageEntity> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i].id != b[i].id ||
          a[i].content != b[i].content ||
          a[i].role != b[i].role ||
          a[i].citations.length != b[i].citations.length) {
        return false;
      }
      for (var j = 0; j < a[i].citations.length; j++) {
        if (a[i].citations[j].snippet != b[i].citations[j].snippet ||
            a[i].citations[j].id != b[i].citations[j].id ||
            a[i].citations[j].pdfName != b[i].citations[j].pdfName ||
            a[i].citations[j].page != b[i].citations[j].page) {
          return false;
        }
      }
    }
    return true;
  }
}
