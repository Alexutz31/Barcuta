# Firestore Rules Audit Status

## Findings from the repository

- `firebase.json` does not configure a Firestore rules or indexes source file.
- The repository contains no `firestore.rules` or `firestore.indexes.json`.
- The Flutter dependencies and call sites do not show Firebase Authentication; Firestore is used directly by the client.
- Host creation now also writes a `gameCodeReservations/{code}` document, which the reviewed rules must cover.
- Firebase CLI and `gcloud` are not available in the current development environment.

These facts do not reveal which rules are currently deployed. In particular, the app's current client behavior is not evidence that the deployed rules are safe or permissive.

## Why rules were not authored here

The game uses unauthenticated client writes for room creation, joins, votes, game state, and player state. Without the deployed rules and an agreed identity model, a new ruleset cannot safely distinguish a legitimate room member from a caller spoofing a game or player ID. A permissive placeholder could expose or corrupt game data; a deny-by-default ruleset could stop the app from working.

## Required next steps

1. Provide read access to the Firestore Rules view or a Firebase CLI session for project `barcuta-971a1`.
2. Decide whether the app will use anonymous Firebase Authentication or another identity mechanism, and how room membership is verified.
3. Export the deployed rules and review them against every client transaction and listener, including the code-reservation path.
4. Add the reviewed rules source to `firebase.json` and write emulator tests for allowed and rejected operations.
5. Review the rules and emulator results before any production deployment.

This document records an audit blocker; it does not claim that the deployed rules were inspected or changed.
