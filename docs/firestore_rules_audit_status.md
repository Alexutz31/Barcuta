# Firestore Rules Audit Status

## Current rules snapshot

The Firebase Console screenshot provided for this task shows this rule:

```text
allow read, write: if request.time < timestamp.date(2026, 12, 12);
```

It appears inside a wildcard document match. This permits unauthenticated reads and writes to every document in the database until December 12, 2026. After that date, the rule denies all client reads and writes. The exact rule is now recorded in `firestore.rules` and referenced by `firebase.json`.

The screenshot is the source for this audit finding; Firebase CLI and `gcloud` are not installed here, so the deployed release could not be independently fetched or verified. No rules were deployed.

## Authorization implications

- The current rule does not check authentication, room membership, player identity, or game phase.
- A caller can read, modify, or delete any Firestore document until the expiry date.
- The rule also covers the `gameCodeReservations/{code}` documents added by the app.
- The app has no Firebase Authentication dependency. A membership-based replacement needs an agreed identity and authorization design; a guessed restrictive ruleset could break current transactions.

## Follow-up before deployment

1. Decide whether the app will use anonymous Firebase Authentication or another identity mechanism, and how room membership is verified.
2. Write rules that validate room membership, allowed fields, and phase-specific mutations.
3. Add Firestore Emulator tests for unauthenticated access, valid members, non-members, and invalid phase transitions.
4. Verify the emulator results against the app's current transaction flows before deploying.

The source file mirrors the provided temporary rule. It is not a hardened ruleset, and this change does not deploy it.

The emulator test is intended to verify the currently active, pre-expiry behavior. The expiry date is checked in the source text; the test does not simulate a request after that date.
