import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gnosis_chat/features/chat/domain/citation_utils.dart';
import 'package:gnosis_chat/features/chat/domain/message_entity.dart';
import 'package:gnosis_chat/features/chat/presentation/widgets/message_bubble.dart';
import 'package:gnosis_chat/l10n/generated/app_localizations.dart';
import 'package:gnosis_chat/services/api/api_client.dart';

class _Fake404ApiClient implements ApiClient {
  _Fake404ApiClient()
      : dio = Dio()
          ..interceptors.add(
            InterceptorsWrapper(
              onRequest: (options, handler) {
                handler.reject(
                  DioException(
                    requestOptions: options,
                    response: Response(
                      requestOptions: options,
                      statusCode: 404,
                      data: {'detail': 'PDF ainda não disponível para este livro.'},
                    ),
                    type: DioExceptionType.badResponse,
                  ),
                );
              },
            ),
          );

  @override
  late final Dio dio;
}

Widget _wrapBubble(Widget child, {List<Override> overrides = const []}) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      locale: const Locale('pt'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: child,
        ),
      ),
    ),
  );
}

void main() {
  group('citation_utils', () {
    final sampleCitations = [
      const CitationEntity(
        id: 'cit-1',
        pdfName: 'Tratado de Psicologia Revolucionária (PT)',
        page: 42,
        snippet: 'A revolução da consciência começa pela auto-observação.',
      ),
      const CitationEntity(
        id: 'cit-2',
        pdfName: 'Os Me\u0301ritos do Sacrifi\u0301cio',
        page: 15,
        snippet: 'O sacrifício pela humanidade gera méritos do coração.',
      ),
    ];

    test('resolves 1-based citation indices safely', () {
      expect(resolveCitation(1, sampleCitations)?.page, equals(42));
      expect(resolveCitation(2, sampleCitations)?.page, equals(15));
      expect(resolveCitation(0, sampleCitations), isNull);
      expect(resolveCitation(3, sampleCitations), isNull);
    });

    test('strips trailing incomplete streaming markers cleanly', () {
      expect(stripIncompleteStreamingCitation('Texto normal [[cite:1'), equals('Texto normal '));
      expect(stripIncompleteStreamingCitation('Texto normal [[cite:'), equals('Texto normal '));
      expect(stripIncompleteStreamingCitation('Texto normal [['), equals('Texto normal '));
      expect(stripIncompleteStreamingCitation('Texto normal [[cite:1]]'), equals('Texto normal [[cite:1]]'));
    });

    test('formats inline citations into readable text for copy and PDF', () {
      const raw = 'A consciência desperta [[cite:1]] e serve [[cite:2]] com amor [[cite:99]] .';
      final formatted = formatInlineCitationsAsText(raw, sampleCitations);
      expect(
        formatted,
        equals(
          'A consciência desperta [Tratado de Psicologia Revolucionária (PT), p. 42] '
          'e serve [Os Me\u0301ritos do Sacrifi\u0301cio, p. 15] com amor.',
        ),
      );
    });

    test('truncates book titles safely with NFD Unicode grapheme clusters and strips (PT)', () {
      final t1 = formatInlinePillTitle('Tratado de Psicologia Revolucionária (PT)', maxChars: 20);
      expect(t1.endsWith('…'), isTrue);
      expect(t1, isNot(contains('(PT)')));

      // NFD decomposed 'e\u0301' must not split combining mark from base letter
      final t2 = formatInlinePillTitle('Os Me\u0301ritos do Sacrifi\u0301cio', maxChars: 7);
      expect(t2, equals('Os Me\u0301r…'));
    });

    test('moves trailing punctuation before inline citation tokens cleanly', () {
      const raw = 'Nosso estado atual [[cite:1]] [[cite:2]]. Na perspectiva, ocorre [[cite:1]], gerando dispersão [[cite:2]].';
      expect(
        normalizeInlineCitationPunctuation(raw),
        equals(
          'Nosso estado atual. [[cite:1]] [[cite:2]] '
          'Na perspectiva, ocorre, [[cite:1]] gerando dispersão. [[cite:2]]',
        ),
      );
      // Already placed after punctuation -> unchanged
      expect(
        normalizeInlineCitationPunctuation('Texto limpo. [[cite:1]]'),
        equals('Texto limpo. [[cite:1]]'),
      );
    });
  });

  group('MessageBubble inline citation pills', () {
    testWidgets('renders inline micro-pill, hides bottom fallback wrap, and opens sheet on tap', (tester) async {
      final message = MessageEntity(
        id: 'msg-inline-1',
        content: 'O Íntimo é o Espírito [[cite:1]].\n\n- Primeiro passo [[cite:2]]\n\n> Síntese com **destaque** e \$x^2\$[[cite:1]].',
        role: MessageRole.assistant,
        timestamp: DateTime(2026),
        citations: const [
          CitationEntity(
            id: 'c1',
            pdfName: 'O Matrimônio Perfeito',
            page: 42,
            snippet: 'O Íntimo é o Espírito em cada ser humano.',
          ),
          CitationEntity(
            id: 'c2',
            pdfName: 'A Grande Rebelião',
            page: 18,
            snippet: 'Auto-observação psicológica no instante.',
          ),
        ],
      );

      await tester.pumpWidget(_wrapBubble(MessageBubble(message: message)));
      await tester.pumpAndSettle();

      // Inline pills render page suffix and truncated/short title
      expect(find.text(' · p.42'), findsNWidgets(2));
      expect(find.text(' · p.18'), findsOneWidget);
      // Legacy bottom chip format (`pdfName p.page`) must NOT be shown
      expect(find.text('O Matrimônio Perfeito p.42'), findsNothing);
      // Raw marker must NOT leak
      expect(find.textContaining('[[cite:'), findsNothing);

      // Tap the inline pill -> opens bottom sheet with full book name & snippet
      await tester.tap(find.text(' · p.42').first);
      await tester.pumpAndSettle();

      expect(find.text('O Matrimônio Perfeito'), findsWidgets);
      expect(find.textContaining('O Íntimo é o Espírito em cada ser humano.'), findsOneWidget);
    });

    testWidgets('rebuilds inline pill when citations update with identical content', (tester) async {
      final initialMsg = MessageEntity(
        id: 'msg-update-1',
        content: 'Texto citado [[cite:1]].',
        role: MessageRole.assistant,
        timestamp: DateTime(2026),
        citations: const [
          CitationEntity(
            id: 'c1',
            pdfName: 'Pistis Sophia',
            page: 99,
            snippet: 'Snippet inicial.',
          ),
        ],
      );

      await tester.pumpWidget(_wrapBubble(MessageBubble(message: initialMsg)));
      await tester.pumpAndSettle();

      final updatedMsg = initialMsg.copyWith(
        citations: const [
          CitationEntity(
            id: 'c1',
            pdfName: 'Pistis Sophia',
            page: 99,
            snippet: 'Snippet atualizado do backend.',
          ),
        ],
      );

      await tester.pumpWidget(_wrapBubble(MessageBubble(message: updatedMsg)));
      await tester.pumpAndSettle();

      await tester.tap(find.text(' · p.99'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Snippet atualizado do backend.'), findsOneWidget);
    });

    testWidgets('falls back to bottom chips for legacy messages without inline markers', (tester) async {
      final legacyMsg = MessageEntity(
        id: 'msg-legacy-1',
        content: 'Resposta antiga [O Livro Amarelo, p. 12].',
        role: MessageRole.assistant,
        timestamp: DateTime(2026),
        citations: const [
          CitationEntity(
            id: 'legacy-1',
            pdfName: 'O Livro Amarelo',
            page: 12,
            snippet: 'Trecho legado.',
          ),
        ],
      );

      await tester.pumpWidget(_wrapBubble(MessageBubble(message: legacyMsg)));
      await tester.pumpAndSettle();

      expect(find.text('O Livro Amarelo p.12'), findsOneWidget);
    });

    testWidgets('hides out-of-range markers and incomplete streaming tail without leaking raw text', (tester) async {
      final streamingMsg = MessageEntity(
        id: 'msg-stream-1',
        content: 'Frase com inválido [[cite:99]] e fim parcial [[cite:1',
        role: MessageRole.assistant,
        timestamp: DateTime(2026),
        citations: const [
          CitationEntity(
            id: 'c1',
            pdfName: 'O Matrimônio Perfeito',
            page: 10,
            snippet: 'Trecho.',
          ),
        ],
      );

      await tester.pumpWidget(_wrapBubble(MessageBubble(message: streamingMsg)));
      await tester.pumpAndSettle();

      expect(find.textContaining('[[cite'), findsNothing);
      expect(find.textContaining('99'), findsNothing);
    });

    testWidgets('shows inline pdfNotAvailable notice inside citation sheet on 404', (tester) async {
      final msg = MessageEntity(
        id: 'msg-pdf-404',
        content: 'Trecho citado [[cite:1]].',
        role: MessageRole.assistant,
        timestamp: DateTime(2026),
        citations: const [
          CitationEntity(
            id: 'c404',
            pdfName: 'Livro Sem PDF',
            page: 7,
            snippet: 'Trecho de teste.',
          ),
        ],
      );

      await tester.pumpWidget(
        _wrapBubble(
          MessageBubble(message: msg),
          overrides: [apiClientProvider.overrideWithValue(_Fake404ApiClient())],
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text(' · p.7'));
      await tester.pumpAndSettle();

      expect(find.text('Abrir na Página'), findsOneWidget);

      await tester.tap(find.text('Abrir na Página'));
      await tester.pumpAndSettle();

      expect(find.text('PDF ainda não disponível para este livro.'), findsOneWidget);
      expect(find.text('Abrir na Página'), findsNothing);
    });
  });
}
