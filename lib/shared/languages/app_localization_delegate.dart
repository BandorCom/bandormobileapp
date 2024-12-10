import 'package:bandar_motor/shared/languages/language_asset/en_language.dart';
import 'package:bandar_motor/shared/languages/language_asset/id_language.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:flutter/material.dart';

class AppLocalizationsDelegate extends LocalizationsDelegate<Languages> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['id', 'en'].contains(locale.languageCode);

  @override
  Future<Languages> load(Locale locale) => _load(locale);

  static Future<Languages> _load(Locale locale) async {
    switch (locale.languageCode) {
      case 'id':
        return IdLanguage();
      case 'en':
        return EnLanguage();
      default:
        return EnLanguage();
    }
  }

  @override
  bool shouldReload(LocalizationsDelegate<Languages> old) => false;
}
