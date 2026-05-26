import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'supported_locales.dart';

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier();
});

class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier() : super(SupportedLocales.english);

  void setLocale(Locale locale) {
    if (!SupportedLocales.all.contains(locale)) return;
    state = locale;
  }

  void clearLocale() {
    state = SupportedLocales.english;
  }
}
