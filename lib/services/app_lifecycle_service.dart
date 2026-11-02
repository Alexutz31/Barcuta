import 'dart:async';
import 'package:flutter/material.dart';
import '../repositories/app_state_repository.dart';
import '../repositories/game_repository.dart';

/// Service that handles app lifecycle events and manages session cleanup
/// when the app is terminated or goes to background for extended periods
class AppLifecycleService with WidgetsBindingObserver {
  AppLifecycleService({
    required AppStateRepository appStateRepository,
    required GameRepository gameRepository,
  })  : _appStateRepository = appStateRepository,
        _gameRepository = gameRepository;

  final AppStateRepository _appStateRepository;
  final GameRepository _gameRepository;
  
  Timer? _backgroundTimer;
  static const Duration _backgroundTimeout = Duration(minutes: 5);
  bool _isInitialized = false;
  int _lifecycleGeneration = 0;

  /// Initialize the lifecycle service
  void initialize() {
    if (_isInitialized) return;
    WidgetsBinding.instance.addObserver(this);
    _isInitialized = true;
    debugPrint('AppLifecycleService initialized');
  }

  /// Dispose the lifecycle service
  void dispose() {
    if (!_isInitialized) return;
    WidgetsBinding.instance.removeObserver(this);
    _backgroundTimer?.cancel();
    _lifecycleGeneration++;
    _isInitialized = false;
    debugPrint('AppLifecycleService disposed');
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    debugPrint('App lifecycle state changed to: $state');
    
    switch (state) {
      case AppLifecycleState.resumed:
        _handleAppResumed();
        break;
      case AppLifecycleState.paused:
        _handleAppPaused();
        break;
      case AppLifecycleState.detached:
        _handleAppDetached();
        break;
      case AppLifecycleState.inactive:
        // App is transitioning between states, no action needed
        break;
      case AppLifecycleState.hidden:
        // App is hidden but still running, treat similar to paused
        _handleAppPaused();
        break;
    }
  }

  /// Handle app being resumed from background
  void _handleAppResumed() {
    debugPrint('App resumed from background');
    _lifecycleGeneration++;
    _backgroundTimer?.cancel();
    _backgroundTimer = null;
  }

  /// Handle app going to background
  void _handleAppPaused() {
    debugPrint('App paused/went to background');
    _startBackgroundTimer();
  }

  /// Handle app being completely detached/terminated
  void _handleAppDetached() {
    debugPrint('App detached/terminated');
    _lifecycleGeneration++;
    _backgroundTimer?.cancel();
    // Best effort only: the platform may stop the process before this request completes.
    _performSessionCleanup();
  }

  /// Start timer for background cleanup
  void _startBackgroundTimer() {
    _backgroundTimer?.cancel();
    final generation = ++_lifecycleGeneration;
    _backgroundTimer = Timer(_backgroundTimeout, () {
      debugPrint('Background timeout reached, performing session cleanup');
      _performSessionCleanup(expectedGeneration: generation);
    });
  }

  /// Perform session cleanup - leave/destroy current game session
  Future<void> _performSessionCleanup({int? expectedGeneration}) async {
    try {
      final currentState = await _appStateRepository.getState();

      if (expectedGeneration != null && expectedGeneration != _lifecycleGeneration) {
        debugPrint('Skipping stale session cleanup after app resumed');
        return;
      }
      
      if (currentState == null || 
          currentState.gameId == null || 
          currentState.playerId == null) {
        debugPrint('No active session to clean up');
        return;
      }

      debugPrint('Cleaning up session: gameId=${currentState.gameId}, isHost=${currentState.isHost}');

      if (currentState.isHost) {
        // If user is host, destroy the game
        await _gameRepository.destroyGame(currentState.gameId!);
        debugPrint('Game destroyed as host left');
      } else {
        // If user is not host, just leave the game
        await _gameRepository.leaveGame(
          gameId: currentState.gameId!,
          playerId: currentState.playerId!,
        );
        debugPrint('Left game as player');
      }

      if (expectedGeneration != null && expectedGeneration != _lifecycleGeneration) {
        debugPrint('App resumed during session cleanup; preserving local app state');
        return;
      }

      // Clear the persisted app state
      await _appStateRepository.clear();
      debugPrint('App state cleared');
      
    } catch (e) {
      debugPrint('Error during session cleanup: $e');
      // Still clear the app state even if cleanup failed
      if (expectedGeneration == null || expectedGeneration == _lifecycleGeneration) {
        try {
          await _appStateRepository.clear();
        } catch (clearError) {
          debugPrint('Error clearing app state: $clearError');
        }
      }
    }
  }

  /// Manually trigger session cleanup (for testing or explicit cleanup)
  Future<void> cleanupSession() async {
    await _performSessionCleanup();
  }
}
