import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPrefs {
  final SharedPreferences _sharedPreferences;

  AppPrefs(this._sharedPreferences);

  static Future<AppPrefs> init() async {
    final prefs = await SharedPreferences.getInstance();
    return AppPrefs(prefs);
  }

  Future<void> setToken(String value) async =>
      await _sharedPreferences.setString(dotenv.env["ACCESS_TOKEN"] ?? "", value);

  Future<void> removeToken() async => await _sharedPreferences.remove(dotenv.env["ACCESS_TOKEN"] ?? "");

  String? getToken() => _sharedPreferences.getString(dotenv.env["ACCESS_TOKEN"] ?? "");

  bool hasToken() => getToken() != null ? true : false;

  static const _localeKey = "locale_code";

  Future<void> setLocale(String languageCode) async => await _sharedPreferences.setString(_localeKey, languageCode);

  String? getLocale() => _sharedPreferences.getString(_localeKey);
}

final appPrefsProvider = FutureProvider<AppPrefs>((ref) async {
  return await AppPrefs.init();
});
