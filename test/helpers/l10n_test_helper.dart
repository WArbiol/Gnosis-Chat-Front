import 'package:flutter/material.dart';
import 'package:gnosis_chat/core/l10n/locale_provider.dart';
import 'package:gnosis_chat/l10n/generated/app_localizations.dart';

/// Wraps a widget under test in a localized [MaterialApp].
/// Defaults to `Locale('pt')` so existing Portuguese assertions continue working
/// while also allowing explicit testing of `'es'` and `'en'`.
Widget buildLocalizedTestApp({
  required Widget home,
  Locale locale = const Locale('pt'),
}) {
  return MaterialApp(
    locale: locale,
    supportedLocales: kSupportedAppLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    home: home,
  );
}
