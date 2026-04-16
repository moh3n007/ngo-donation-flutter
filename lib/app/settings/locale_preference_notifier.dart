import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/shared_preferences_provider.dart';

/// `null` means follow the device locale (within supported app locales).
class LocalePreferenceNotifier extends Notifier<Locale?> {
  static const _prefsKey = 'app_locale_override';

  @override
  Locale? build() {
    final prefs = ref.read(sharedPreferencesProvider);
    final raw = prefs.getString(_prefsKey);
    if (raw == null || raw == 'system') {
      return null;
    }
    return Locale(raw);
  }

  /// Pass `null` to use the device default.
  Future<void> setLocale(Locale? locale) async {
    state = locale;
    final prefs = ref.read(sharedPreferencesProvider);
    if (locale == null) {
      await prefs.setString(_prefsKey, 'system');
    } else {
      await prefs.setString(_prefsKey, locale.languageCode);
    }
  }
}

final localePreferenceProvider =
    NotifierProvider<LocalePreferenceNotifier, Locale?>(
  LocalePreferenceNotifier.new,
);
