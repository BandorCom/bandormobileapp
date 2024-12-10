import 'package:bandar_motor/shared/languages/language_preferences.dart';
import 'package:flutter/material.dart';

class LanguageProvider with ChangeNotifier {
  LanguagePreferences languagePreferences = LanguagePreferences();
  String _language = 'id';

  String get language => _language;

  set language(String value) {
    _language = value;
    languagePreferences.setLanguage(value);
    notifyListeners();
  }
}
