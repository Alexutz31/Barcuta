# App Lifecycle Management

`AppLifecycleService` performs best-effort cleanup of the locally persisted game session. Mobile platforms may suspend or terminate the process without allowing asynchronous Firestore work to finish, so lifecycle callbacks do not guarantee remote cleanup.

## Current behavior

- `paused` and `hidden` start or restart a five-minute timer.
- `resumed` cancels the timer. A generation check prevents a timer that already fired from starting stale cleanup after the app resumes.
- If the timer completes while the app remains alive, a host marks the game destroyed and a participant leaves the game. The local app state is then cleared.
- `detached` attempts the same remote cleanup immediately, but the platform may stop the process before the request completes.
- Explicit in-app leave/destroy actions remain the reliable client-side cleanup path.

If the Firestore request has already started when the app resumes, it cannot be cancelled; the generation check only prevents stale work before the request and prevents that work from clearing newer local app state.

## Integration

`MyApp` initializes the service after the first frame. Initialization checks that the widget is still mounted, and disposal is safe if the callback has not run.

## Configuration

The background timeout is five minutes (`Duration(minutes: 5)`) in `AppLifecycleService`.

## Limitations and follow-up

There is no server-side stale-game expiry in this repository. If abandoned sessions need guaranteed cleanup, add an authoritative server-side expiry mechanism and estimate its bounded Firestore reads, writes, storage, and function/task execution costs before implementation. Client lifecycle callbacks alone cannot provide that guarantee.

Lifecycle tests can verify timer cancellation, generation invalidation, and safe initialization/disposal. They cannot prove that iOS, Android, desktop, or web will invoke termination callbacks or keep the app running long enough to complete a network request.
