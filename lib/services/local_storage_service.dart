import 'package:shared_preferences/shared_preferences.dart';
import 'package:responsi/models/user.dart';
import 'package:responsi/models/articles.dart';

class LocalStorageService {
  static const String _keyUsername = 'username';
  static const String _keyPassword = 'password';
  static const String _keyFavorites = 'favorites';

  Future<void> saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUsername, user.username);
    await prefs.setString(_keyPassword, user.password);
  }

  Future<User?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString(_keyUsername);
    final password = prefs.getString(_keyPassword);

    if (username == null || password == null) {
      return null;
    }

    return User(username: username, password: password);
  }

  Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUsername);
    await prefs.remove(_keyPassword);
  }

  Future<void> saveFavorites(List<Article> favorites) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = favorites.map((a) => a.toJsonString()).toList();
    await prefs.setStringList(_keyFavorites, jsonList);
  }

  Future<List<Article>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_keyFavorites) ?? [];
    return jsonList.map((s) => Article.fromJsonString(s)).toList();
  }
}
