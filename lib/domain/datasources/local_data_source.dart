/// Local data source interface for persistent storage operations
///
/// This interface belongs in the DOMAIN layer (Dependency Inversion Principle)
/// The data layer will implement this interface
/// Provides abstraction for local storage operations (SharedPreferences, Hive, etc.)
abstract class LocalDataSource {
  // Language settings
  String? getLanguage();
  Future<bool> setLanguage(String languageCode);

  // Theme settings
  String? getThemeMode();
  Future<bool> setThemeMode(String themeMode);

  // Authentication
  String? getAuthToken();
  Future<bool> setAuthToken(String token);
  Future<bool> removeAuthToken();

  // Generic key-value operations
  Future<bool> setString(String key, String value);
  String? getString(String key);

  Future<bool> setInt(String key, int value);
  int? getInt(String key);

  Future<bool> setBool(String key, bool value);
  bool? getBool(String key);

  Future<bool> setDouble(String key, double value);
  double? getDouble(String key);

  Future<bool> setStringList(String key, List<String> value);
  List<String>? getStringList(String key);

  Future<bool> remove(String key);
  Future<bool> clear();
  bool containsKey(String key);
}

