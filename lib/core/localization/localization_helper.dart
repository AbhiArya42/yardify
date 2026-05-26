import 'package:flutter/material.dart';

class LocalizationHelper {
  static String getLanguageName(Locale locale) {
    switch (locale.languageCode) {
      case 'en':
        return 'English';
      case 'hi':
        return 'हिन्दी';
      case 'fr':
        return 'Français';
      default:
        return 'English';
    }
  }
}
