import 'package:flutter/material.dart';
import 'dart:ui';

// LocaleProvider sınıfı
class LocaleProvider extends ChangeNotifier {
  Locale _locale;

  Locale get locale => _locale;

  LocaleProvider({required Locale initialLocale}) : _locale = initialLocale;

  void setLocale(Locale locale) {
    _locale = locale;
    notifyListeners();
  }

  void resetToSystemLocale() {
    _locale = WidgetsBinding.instance.platformDispatcher.locale;
    notifyListeners();
  }
}

extension LocaleExtension on Locale {
  String get languageName {
    switch (languageCode) {
      case 'en':
        return 'English';
      case 'tr':
        return 'Türkçe';
      default:
        return languageCode;
    }
  }
}
