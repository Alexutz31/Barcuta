# App Lifecycle Management

This document describes the app lifecycle management system implemented to handle session cleanup when users close the app.

## Overview

When users completely close/kill the app (not just putting it in background), they should automatically leave their current game session. This prevents abandoned sessions and ensures proper cleanup of game resources.

## Implementation

### AppLifecycleService

The `AppLifecycleService` class (`lib/services/app_lifecycle_service.dart`) implements `WidgetsBindingObserver` to monitor app lifecycle state changes.

#### Key Features:

1. **App State Monitoring**: Listens to app lifecycle state changes (resumed, paused, detached, etc.)

2. **Background Timer**: When the app goes to background, starts a 5-minute timer. If the app doesn't return within this time, it triggers session cleanup.

3. **Immediate Cleanup**: When the app is completely terminated (`AppLifecycleState.detached`), it immediately performs session cleanup.

4. **Session Cleanup Logic**:
   - If user is a host: Destroys the entire game
   - If user is a player: Leaves the game
   - Clears persisted app state

#### Lifecycle States Handled:

- **resumed**: App comes back from background - cancels cleanup timer
- **paused**: App goes to background - starts 5-minute cleanup timer  
- **hidden**: App is hidden but running - treats similar to paused
- **inactive**: App transitioning between states - no action
- **detached**: App completely terminated - immediate cleanup

### Integration

The service is integrated into the main app (`lib/main.dart`):

1. Created in `_MyAppState.initState()` after repositories are available
2. Initialized with `AppStateRepository` and `GameRepository` instances
3. Properly disposed in `_MyAppState.dispose()`

### Error Handling

The service includes robust error handling:

- Catches exceptions during cleanup operations
- Still clears app state even if game operations fail
- Logs errors using `debugPrint` for debugging

## Usage

The service is automatically initialized when the app starts and requires no manual intervention. It works transparently in the background.

### Manual Cleanup

For testing or explicit cleanup, you can call:

```dart
await lifecycleService.cleanupSession();
```

## Configuration

### Background Timeout

The background timeout is set to 5 minutes (`Duration(minutes: 5)`). This can be adjusted in the `AppLifecycleService` class:

```dart
static const Duration _backgroundTimeout = Duration(minutes: 5);
```

### Debug Logging

The service uses `debugPrint` for logging lifecycle events and cleanup operations. These logs are only visible in debug builds.

## Testing

The service can be tested by:

1. Starting a game session
2. Putting the app in background for more than 5 minutes
3. Or completely closing/killing the app
4. Checking that the user is no longer in the game session

## Platform Support

This implementation works across all Flutter platforms:
- Android
- iOS  
- Windows
- macOS
- Linux
- Web

The underlying `WidgetsBindingObserver` is supported on all platforms, though the exact behavior of lifecycle states may vary slightly between platforms.
