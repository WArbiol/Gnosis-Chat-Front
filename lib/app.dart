import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gnosis_chat/core/l10n/l10n_extensions.dart';
import 'package:gnosis_chat/core/l10n/locale_provider.dart';
import 'package:gnosis_chat/core/router/app_router.dart';
import 'package:gnosis_chat/core/theme/app_theme.dart';
import 'package:gnosis_chat/features/auth/presentation/auth_provider.dart';
import 'package:gnosis_chat/l10n/generated/app_localizations.dart';

class GnosisApp extends ConsumerStatefulWidget {
  const GnosisApp({super.key});

  @override
  ConsumerState<GnosisApp> createState() => _GnosisAppState();
}

class _GnosisAppState extends ConsumerState<GnosisApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    Future.microtask(() {
      ref.read(localeSyncCallbackProvider.notifier).state = (code) async {
        await ref.read(authProvider.notifier).updatePreferredLocale(code);
      };
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeLocales(List<Locale>? locales) {
    final primary = (locales != null && locales.isNotEmpty) ? locales.first : null;
    ref.read(localeProvider.notifier).handlePlatformLocaleChanged(primary);
  }

  @override
  Widget build(BuildContext context) {
    final localeState = ref.watch(localeProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      locale: localeState.effectiveLocale,
      supportedLocales: kSupportedAppLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      localeResolutionCallback: (deviceLocale, supportedLocales) =>
          resolveSupportedLocale(deviceLocale),
      routerConfig: appRouter,
    );
  }
}
