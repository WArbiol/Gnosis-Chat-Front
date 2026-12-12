import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

final localeCacheProvider = Provider<LocaleCache>((ref) => LocaleCache());

/// Synchronous Hive persistence for the user's manual language preference.
/// Opened in `main.dart` before `runApp` to prevent any first-frame locale flicker.
class LocaleCache {
  static const String boxName = 'settings_box';
  static const String _localeKey = 'preferred_locale';

  Box<String>? _box;

  Box<String>? get _openBox {
    if (_box != null && _box!.isOpen) return _box;
    if (Hive.isBoxOpen(boxName)) {
      _box = Hive.box<String>(boxName);
      return _box;
    }
    return null;
  }

  /// Returns `'pt'`, `'es'`, `'en'`, or `null` (automatic detection).
  String? loadLocaleCode() {
    try {
      final value = _openBox?.get(_localeKey);
      if (value == 'pt' || value == 'es' || value == 'en') {
        return value;
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  /// Saves `'pt'`, `'es'`, `'en'`, or clears the preference when `null`.
  Future<void> saveLocaleCode(String? code) async {
    try {
      final box = _openBox;
      if (box == null) return;
      if (code == null || (code != 'pt' && code != 'es' && code != 'en')) {
        await box.delete(_localeKey);
      } else {
        await box.put(_localeKey, code);
      }
    } catch (_) {}
  }
}
