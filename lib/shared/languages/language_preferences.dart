import 'package:shared_preferences/shared_preferences.dart';

class LanguagePreferences {
  setLanguage(String value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('language', value);
  }

  Future<String> getLanguage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? result = prefs.getString('language');

    return result ?? 'id';
  }

  static Future<String> getLanguageAccessable() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? result = prefs.getString('language');

    return result ?? 'id';
  }
}
