import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';

class LocalStorage {
  final SharedPreferences _prefs;
  
  LocalStorage(this._prefs);
  
  // Theme
  Future<void> setThemeMode(String mode) async {
    await _prefs.setString(AppConstants.themeKey, mode);
  }
  
  String? getThemeMode() {
    return _prefs.getString(AppConstants.themeKey);
  }
  
  // Language
  Future<void> setLanguage(String languageCode) async {
    await _prefs.setString(AppConstants.languageKey, languageCode);
  }
  
  String? getLanguage() {
    return _prefs.getString(AppConstants.languageKey);
  }
  
  // Generic methods
  Future<void> setString(String key, String value) async {
    await _prefs.setString(key, value);
  }
  
  String? getString(String key) {
    return _prefs.getString(key);
  }
  
  Future<void> setBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }
  
  bool? getBool(String key) {
    return _prefs.getBool(key);
  }
  
  Future<void> remove(String key) async {
    await _prefs.remove(key);
  }
}