import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_base/domain/datasources/local_data_source.dart';

/// Implementation of LocalDataSource using SharedPreferences
///
/// This is the DATA layer implementation of the domain interface
/// Uses SharedPreferences for persistent storage
/// Can be easily replaced with Hive, SQLite, or other storage solutions
class LocalDataSourceImpl implements LocalDataSource {
  final SharedPreferences _prefs;

  LocalDataSourceImpl(this._prefs);

  // Storage keys
  static const String _keyLanguage = 'language';
  static const String _keyThemeMode = 'theme_mode';
  static const String _keyAuthToken = 'auth_token';

  // Language
  @override
  String? getLanguage() {
    return _prefs.getString(_keyLanguage);
  }

  @override
  Future<bool> setLanguage(String languageCode) async {
    return await _prefs.setString(_keyLanguage, languageCode);
  }

  // Theme Mode
  @override
  String? getThemeMode() {
    return _prefs.getString(_keyThemeMode);
  }

  @override
  Future<bool> setThemeMode(String themeMode) async {
    return await _prefs.setString(_keyThemeMode, themeMode);
  }

  // Authentication
  @override
  String? getAuthToken() {
    return _prefs.getString(_keyAuthToken);
  }

  @override
  Future<bool> setAuthToken(String token) async {
    return await _prefs.setString(_keyAuthToken, token);
  }

  @override
  Future<bool> removeAuthToken() async {
    return await _prefs.remove(_keyAuthToken);
  }

  // Generic methods
  @override
  Future<bool> setString(String key, String value) async {
    return await _prefs.setString(key, value);
  }

  @override
  String? getString(String key) {
    return _prefs.getString(key);
  }

  @override
  Future<bool> setInt(String key, int value) async {
    return await _prefs.setInt(key, value);
  }

  @override
  int? getInt(String key) {
    return _prefs.getInt(key);
  }

  @override
  Future<bool> setBool(String key, bool value) async {
    return await _prefs.setBool(key, value);
  }

  @override
  bool? getBool(String key) {
    return _prefs.getBool(key);
  }

  @override
  Future<bool> setDouble(String key, double value) async {
    return await _prefs.setDouble(key, value);
  }

  @override
  double? getDouble(String key) {
    return _prefs.getDouble(key);
  }

  @override
  Future<bool> setStringList(String key, List<String> value) async {
    return await _prefs.setStringList(key, value);
  }

  @override
  List<String>? getStringList(String key) {
    return _prefs.getStringList(key);
  }

  @override
  Future<bool> remove(String key) async {
    return await _prefs.remove(key);
  }

  @override
  Future<bool> clear() async {
    return await _prefs.clear();
  }

  @override
  bool containsKey(String key) {
    return _prefs.containsKey(key);
  }
}

