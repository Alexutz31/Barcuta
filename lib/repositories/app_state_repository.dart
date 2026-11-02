import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class AppStateKeys {
  static const appState = 'app_state';
}

class AppState {
  final String route; // e.g., '/', '/lounge'
  final String? gameId;
  final String? playerId;
  final bool isHost;

  const AppState({
    required this.route,
    this.gameId,
    this.playerId,
    required this.isHost,
  });

  Map<String, dynamic> toMap() => {
        'route': route,
        'gameId': gameId,
        'playerId': playerId,
        'isHost': isHost,
      };

  factory AppState.fromMap(Map<String, dynamic> map) => AppState(
        route: map['route'] as String? ?? '/',
        gameId: map['gameId'] as String?,
        playerId: map['playerId'] as String?,
        isHost: (map['isHost'] as bool?) ?? false,
      );
}

class AppStateRepository {
  Future<AppState?> getState() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppStateKeys.appState);
    if (raw == null) return null;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return AppState.fromMap(map);
    } catch (_) {
      return null;
    }
  }

  Future<void> setState(AppState state) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppStateKeys.appState, jsonEncode(state.toMap()));
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppStateKeys.appState);
  }
}

