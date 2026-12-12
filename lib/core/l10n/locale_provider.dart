import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gnosis_chat/core/l10n/locale_cache.dart';

const List<Locale> kSupportedAppLocales = [
  Locale('en'),
  Locale('pt'),
  Locale('es'),
];

/// Resolves a raw device/browser [Locale] to one of the 3 supported locales:
/// - `pt*` -> `Locale('pt')`
/// - `es*` -> `Locale('es')`
/// - any other language -> `Locale('en')`
Locale resolveSupportedLocale(Locale? deviceLocale) {
  final lang = deviceLocale?.languageCode.toLowerCase();
  return switch (lang) {
    'pt' => const Locale('pt'),
    'es' => const Locale('es'),
    _ => const Locale('en'),
  };
}

/// Resolves the effective app locale synchronously from Hive (if saved) or
/// from the system/browser primary locale (for HTTP headers outside widget tree).
Locale resolveCurrentEffectiveLocale([LocaleCache? cache]) {
  final manualCode = (cache ?? LocaleCache()).loadLocaleCode();
  if (manualCode != null) {
    return Locale(manualCode);
  }
  return resolveSupportedLocale(PlatformDispatcher.instance.locale);
}

class LocaleState {
  const LocaleState({
    required this.effectiveLocale,
    this.manualLocaleCode,
  });

  /// The locale currently rendered by the app (`pt`, `es`, or `en`).
  final Locale effectiveLocale;

  /// `'pt'`, `'es'`, `'en'`, or `null` when following system/browser detection.
  final String? manualLocaleCode;

  bool get isAuto => manualLocaleCode == null;

  String get languageCode => effectiveLocale.languageCode;
}

class LocaleNotifier extends StateNotifier<LocaleState> {
  LocaleNotifier(
    this._cache, {
    Locale? deviceLocaleOverride,
    Future<void> Function(String? localeCode)? onSyncRemote,
  })  : _deviceLocaleOverride = deviceLocaleOverride,
        _onSyncRemote = onSyncRemote,
        super(_initialState(_cache, deviceLocaleOverride));

  final LocaleCache _cache;
  final Locale? _deviceLocaleOverride;
  final Future<void> Function(String? localeCode)? _onSyncRemote;

  static LocaleState _initialState(LocaleCache cache, Locale? deviceOverride) {
    final savedCode = cache.loadLocaleCode();
    if (savedCode != null) {
      return LocaleState(
        effectiveLocale: Locale(savedCode),
        manualLocaleCode: savedCode,
      );
    }
    final detected = resolveSupportedLocale(
      deviceOverride ?? PlatformDispatcher.instance.locale,
    );
    return LocaleState(effectiveLocale: detected, manualLocaleCode: null);
  }

  Locale _detectDeviceLocale() => resolveSupportedLocale(
        _deviceLocaleOverride ?? PlatformDispatcher.instance.locale,
      );

  /// Updates locale locally (Hive + state) immediately and syncs to backend if logged in.
  Future<void> setLocaleCode(String? code, {bool syncRemote = true}) async {
    final normalized = (code == 'pt' || code == 'es' || code == 'en') ? code : null;
    await _cache.saveLocaleCode(normalized);

    final nextEffective =
        normalized != null ? Locale(normalized) : _detectDeviceLocale();

    state = LocaleState(
      effectiveLocale: nextEffective,
      manualLocaleCode: normalized,
    );

    if (syncRemote && _onSyncRemote != null) {
      try {
        await _onSyncRemote(normalized);
      } catch (_) {
        // Non-blocking: local preference is already applied & cached
      }
    }
  }

  /// Synchronizes locale preference with the authenticated account profile:
  /// - If the account has an explicit `preferredLocale`, adopt it locally (Web <-> Mobile sync).
  /// - If the account has `null` and the user already picked a manual language before login,
  ///   persist that manual choice to the account.
  Future<void> syncFromAccount(String? remotePreferredLocale) async {
    final remoteValid = (remotePreferredLocale == 'pt' ||
            remotePreferredLocale == 'es' ||
            remotePreferredLocale == 'en')
        ? remotePreferredLocale
        : null;

    if (remoteValid != null) {
      if (state.manualLocaleCode != remoteValid) {
        await setLocaleCode(remoteValid, syncRemote: false);
      }
      return;
    }

    // Remote is NULL (auto): if user chose a language on LoginScreen before signing in, push it
    final localManual = state.manualLocaleCode;
    if (localManual != null && _onSyncRemote != null) {
      try {
        await _onSyncRemote(localManual);
      } catch (_) {}
    }
  }

  /// Called when OS/browser locale changes while in automatic mode.
  void handlePlatformLocaleChanged([Locale? newDeviceLocale]) {
    if (state.manualLocaleCode != null) return;
    final detected = resolveSupportedLocale(
      newDeviceLocale ?? _deviceLocaleOverride ?? PlatformDispatcher.instance.locale,
    );
    if (detected != state.effectiveLocale) {
      state = LocaleState(effectiveLocale: detected, manualLocaleCode: null);
    }
  }
}

final localeSyncCallbackProvider =
    StateProvider<Future<void> Function(String? localeCode)?>(
  (ref) => null,
);

final localeProvider = StateNotifierProvider<LocaleNotifier, LocaleState>((ref) {
  final cache = ref.watch(localeCacheProvider);
  return LocaleNotifier(
    cache,
    onSyncRemote: (code) async {
      final cb = ref.read(localeSyncCallbackProvider);
      if (cb != null) {
        await cb(code);
      }
    },
  );
});
