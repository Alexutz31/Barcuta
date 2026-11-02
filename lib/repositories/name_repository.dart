import 'package:shared_preferences/shared_preferences.dart';

class NameRepository {
  static const _keyPlayerName = 'player_name';

  Future<String?> getName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyPlayerName);
  }

  Future<void> setName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyPlayerName, name);
  }
}

