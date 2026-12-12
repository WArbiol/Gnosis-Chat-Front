import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gnosis_chat/core/l10n/l10n_extensions.dart';
import 'package:gnosis_chat/core/l10n/locale_cache.dart';
import 'package:gnosis_chat/core/l10n/locale_provider.dart';
import 'package:gnosis_chat/features/chat/data/suggested_questions_service.dart';
import 'package:gnosis_chat/l10n/generated/app_localizations.dart';
import 'package:gnosis_chat/shared/widgets/language_selector.dart';

class _InMemoryLocaleCache extends LocaleCache {
  String? stored;

  @override
  String? loadLocaleCode() => stored;

  @override
  Future<void> saveLocaleCode(String? code) async {
    stored = (code == 'pt' || code == 'es' || code == 'en') ? code : null;
  }
}

void main() {
  group('resolveSupportedLocale', () {
    test('maps pt* locales to Portuguese', () {
      expect(resolveSupportedLocale(const Locale('pt', 'BR')), const Locale('pt'));
      expect(resolveSupportedLocale(const Locale('pt', 'PT')), const Locale('pt'));
      expect(resolveSupportedLocale(const Locale('pt')), const Locale('pt'));
    });

    test('maps es* locales to Spanish', () {
      expect(resolveSupportedLocale(const Locale('es', 'ES')), const Locale('es'));
      expect(resolveSupportedLocale(const Locale('es', 'MX')), const Locale('es'));
      expect(resolveSupportedLocale(const Locale('es', 'AR')), const Locale('es'));
      expect(resolveSupportedLocale(const Locale('es')), const Locale('es'));
    });

    test('falls back to English for all other locales or null', () {
      expect(resolveSupportedLocale(const Locale('en', 'US')), const Locale('en'));
      expect(resolveSupportedLocale(const Locale('en', 'GB')), const Locale('en'));
      expect(resolveSupportedLocale(const Locale('fr', 'FR')), const Locale('en'));
      expect(resolveSupportedLocale(const Locale('de', 'DE')), const Locale('en'));
      expect(resolveSupportedLocale(const Locale('ja', 'JP')), const Locale('en'));
      expect(resolveSupportedLocale(null), const Locale('en'));
    });
  });

  group('LocaleNotifier hybrid persistence and sync', () {
    test('uses detected device locale when cache is empty', () {
      final cache = _InMemoryLocaleCache();
      final notifier = LocaleNotifier(
        cache,
        deviceLocaleOverride: const Locale('es', 'CO'),
      );

      expect(notifier.state.isAuto, isTrue);
      expect(notifier.state.effectiveLocale, const Locale('es'));
    });

    test('loads saved manual locale synchronously without flicker', () {
      final cache = _InMemoryLocaleCache()..stored = 'en';
      final notifier = LocaleNotifier(
        cache,
        deviceLocaleOverride: const Locale('pt', 'BR'),
      );

      expect(notifier.state.isAuto, isFalse);
      expect(notifier.state.effectiveLocale, const Locale('en'));
    });

    test('setLocaleCode updates cache, state, and triggers remote sync', () async {
      final cache = _InMemoryLocaleCache();
      String? syncedCode;
      final notifier = LocaleNotifier(
        cache,
        deviceLocaleOverride: const Locale('pt', 'BR'),
        onSyncRemote: (code) async => syncedCode = code,
      );

      await notifier.setLocaleCode('es');
      expect(cache.stored, 'es');
      expect(notifier.state.effectiveLocale, const Locale('es'));
      expect(syncedCode, 'es');
    });

    test('syncFromAccount adopts remote preference when non-null', () async {
      final cache = _InMemoryLocaleCache();
      final notifier = LocaleNotifier(
        cache,
        deviceLocaleOverride: const Locale('pt', 'BR'),
      );

      await notifier.syncFromAccount('en');
      expect(cache.stored, 'en');
      expect(notifier.state.effectiveLocale, const Locale('en'));
    });

    test('syncFromAccount pushes pre-login manual choice when remote is null', () async {
      final cache = _InMemoryLocaleCache()..stored = 'es';
      String? pushedCode;
      final notifier = LocaleNotifier(
        cache,
        deviceLocaleOverride: const Locale('pt', 'BR'),
        onSyncRemote: (code) async => pushedCode = code,
      );

      await notifier.syncFromAccount(null);
      expect(pushedCode, 'es');
    });
  });

  group('Localized SSE status and asset routing', () {
    test('translates all agent SSE codes across PT, ES, and EN', () {
      final pt = lookupAppLocalizations(const Locale('pt'));
      final es = lookupAppLocalizations(const Locale('es'));
      final en = lookupAppLocalizations(const Locale('en'));

      for (final code in [
        'orchestrator',
        'researcher',
        'critique',
        'writer',
        'writer_slow',
        'direct_response',
        'ask_user',
      ]) {
        expect(pt.agentStatusLabel(code), isNotEmpty);
        expect(es.agentStatusLabel(code), isNotEmpty);
        expect(en.agentStatusLabel(code), isNotEmpty);
        expect(pt.agentStatusLabel(code), isNot(en.agentStatusLabel(code)));
      }
    });

    test('maps locale codes to correct suggested questions assets', () {
      expect(
        suggestedQuestionsAssetForLocale('pt'),
        'assets/data/suggested_questions_c1.json',
      );
      expect(
        suggestedQuestionsAssetForLocale('es'),
        'assets/data/suggested_questions_c1_es.json',
      );
      expect(
        suggestedQuestionsAssetForLocale('en'),
        'assets/data/suggested_questions_c1_en.json',
      );
    });
  });

  testWidgets('LanguageSelector switches active locale on tap', (tester) async {
    final cache = _InMemoryLocaleCache()..stored = 'pt';
    final container = ProviderContainer(
      overrides: [
        localeCacheProvider.overrideWithValue(cache),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: Consumer(
          builder: (context, ref, _) {
            final localeState = ref.watch(localeProvider);
            return MaterialApp(
              locale: localeState.effectiveLocale,
              supportedLocales: kSupportedAppLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: const Scaffold(
                body: Center(child: LanguageSelector(compact: true)),
              ),
            );
          },
        ),
      ),
    );

    expect(container.read(localeProvider).languageCode, 'pt');

    await tester.tap(find.text('ES'));
    await tester.pumpAndSettle();
    expect(container.read(localeProvider).languageCode, 'es');
    expect(cache.stored, 'es');

    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();
    expect(container.read(localeProvider).languageCode, 'en');
    expect(cache.stored, 'en');
  });

  testWidgets('LanguageSelector profile tile opens picker dialog and updates locale', (
    tester,
  ) async {
    final cache = _InMemoryLocaleCache()..stored = 'en';
    final container = ProviderContainer(
      overrides: [
        localeCacheProvider.overrideWithValue(cache),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: Consumer(
          builder: (context, ref, _) {
            final localeState = ref.watch(localeProvider);
            return MaterialApp(
              locale: localeState.effectiveLocale,
              supportedLocales: kSupportedAppLocales,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              home: const Scaffold(
                body: Center(child: LanguageSelector()),
              ),
            );
          },
        ),
      ),
    );

    expect(find.text('Language'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);

    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();

    expect(find.text('Português'), findsOneWidget);
    expect(find.text('Español'), findsOneWidget);

    await tester.tap(find.text('Español'));
    await tester.pumpAndSettle();

    expect(container.read(localeProvider).languageCode, 'es');
    expect(cache.stored, 'es');
    expect(find.text('Idioma'), findsOneWidget);
    expect(find.text('Español'), findsOneWidget);
  });
}
