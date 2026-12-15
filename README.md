# Barcuța (The Boat) — Flutter Card Game

Barcuța is a multiplayer card game for two to eight players on Android and iOS. Host or join a match with a room code, build a hand through card predictions, then play through the Common Table and the Boat. The Flutter UI sits on top of a deterministic Dart game engine that supports repeatable simulations and tests.

[View the public project showcase](https://alexandru-apetroaei-projects.flowingpier16.chatgpt.site/barcuta/)

## Screenshots

Android captures from a local two-player test match. Select an image to open it full size.

<p>
  <a href="docs/screenshots/barcuta.webp"><img src="docs/screenshots/barcuta.webp" width="175" alt="Barcuța home screen with host and join controls"></a>
  <a href="docs/screenshots/barcuta-lobby.webp"><img src="docs/screenshots/barcuta-lobby.webp" width="175" alt="Local game lobby with two players"></a>
  <a href="docs/screenshots/barcuta-warmup.webp"><img src="docs/screenshots/barcuta-warmup.webp" width="175" alt="Warmup round with red and black prediction controls"></a>
  <a href="docs/screenshots/barcuta-commontable.webp"><img src="docs/screenshots/barcuta-commontable.webp" width="175" alt="Shared cards and the player hand in the Common Table phase"></a>
</p>

## Table of contents

* [Overview](#overview)
* [Gameplay in 3 Phases](#gameplay-in-3-phases)
* [Key Features (mapped to Epics)](#key-features-mapped-to-epics)
* [Data Model](#data-model)
* [Project Structure](#project-structure)
* [Getting Started](#getting-started)
* [Running & Building](#running--building)
* [Testing Strategy](#testing-strategy)
* [Accessibility (a11y)](#accessibility-a11y)
* [Localization](#localization)
* [Settings & Variants](#settings--variants)
* [Telemetry & Privacy](#telemetry--privacy)
* [Roadmap](#roadmap)
* [Glossary](#glossary)
* [Contributing](#contributing)
* [License](#license)

---

## Overview

Barcuța is a multiplayer card game implemented as a Flutter app (Android + iOS). The repository
centers on a *deterministic core engine* with a thin UI layer: you can simulate, test, and replay
entire matches across the three gameplay phases. The product scope, acceptance criteria, and edge
cases come straight from the team’s epics & stories document.&#x20;

> *Players:* 2–8
> *Deck:* Standard 52-card (no Jokers). Ace high (14).&#x20;

---

## Gameplay in 3 Phases

### Phase 1 — Warmup (hand building)

Each player answers four prompts in turn to build a 4‑card hand: *Red/Black, **Higher/Lower (vs.
first card), **Between/Outside, **Suit Same/Different. Incorrect calls add penalties. Equality
handling is strict (see *Edge cases below).&#x20;

### Phase 2 — Common Table (series & multipliers)

Five consecutive *series* are played with decreasing middle exposure (5 → 4 → 3 → 2 → 1 cards).
Players may lay any number of cards that *match the exposed ranks* (suits ignored) and assign
penalties per card to a chosen opponent, scaled by the current multiplier (1–5). After all turns in
a series, the middle clears automatically. After the 5th series, determine who qualifies for the
*Boat* (those with the most cards in hand, ties included; none → skip Boat).&#x20;

### Phase 3 — The Boat (waves & steps)

Deal *Steps 1–4 face up, Step 5 face down. A **wave* can start only when all remaining boat players
are at Step 1. A single shared flip applies to Steps 2–4 for all active players; incorrect/equal
results in +1 penalty and a drop to Step 1. If any player reaches Step 5, the *next flip is
dedicated* to Step 5 players who choose Higher/Lower vs. the hidden card; after the reveal, the
entire boat is *reconstructed (4 up + 1 down)* and a new wave begins. Deck exhaustion ends Phase 3
immediately.&#x20;

> *Edge-case highlights*:
> • *Equality* is wrong in Phase 1 (Steps 2 & 3) unless the “Jackpot=Equal” variant is enabled;
> equality is always wrong in the Boat.
> • If you cannot rebuild the Boat (fewer than 5 cards) or the deck ends, *Phase 3 ends*.&#x20;

---

## Key Features (mapped to Epics)

*Engine & Persistence (Epic A)*

* New match with *2–8 players*, shuffled deck, clockwise turn order.
* Local persistence and exact resume (phase, deck/discards, hands, penalties, series, boat
  steps/wave progress).
* Penalty ledger per player with sources and *undo last action* (host only).
* Correct end conditions for Phase 3 and no‑entrant scenarios.&#x20;

*Phase 1 UX/Logic (Epic B)*

* Sequential prompts (R/B, Hi/Lo, Between/Outside, Suit Same/Different).
* Enforced input rules and penalty application; hand reaches *exactly 4 cards* before turn
  passes.&#x20;

*Phase 2 Mechanics (Epic C)*

* Series sequencing: *5 → 4 → 3 → 2 → 1*.
* Rank-only matches, optional *Pass*, auto-progression between series.
* Per-card *targeted penalties* scaled by multiplier.
* *Boat qualification* by most cards held.&#x20;

*Phase 3 (Boat) (Epic D)*

* Boat setup (4 up + 1 down), *waves* flow, shared flips for Steps 2–4, dedicated Step 5 flips,
  mandatory reconstruction, deck exhaustion handling.&#x20;

*Settings & Variants (Epic E)*

* Toggle *Jackpot = Equal* variant for Phase 1 Steps 2 & 3.
* *Penalty catalog* (non‑alcoholic default), add/edit/reorder; random or targeted assignment.
* Turn order & player management, sound/haptics/animation options.&#x20;

*UX, Visuals & Feedback (Epic F)*

* Smooth card animations; clear prompts/status; explicit penalty feedback; one‑step undo (host)
  .&#x20;

*Accessibility (Epic G)*

* Screen reader labels (e.g., “Ace of Spades”), colorblind support, dynamic text & high contrast,
  haptics (toggle).&#x20;

*Onboarding & Help (Epic H)*

* Interactive tutorial plus in‑app rulebook with diagrams and search.&#x20;

*Localization (Epic I)*

* *English & Romanian* at launch; consistent terminology (“Boat / Barcuța,” “Series,” “Multiplier,”
  “Wave,” “Step”).&#x20;

*QA, Testing & Telemetry (Epic J)*

* Deterministic unit tests, *golden tests* for widgets, privacy‑respecting event logging.&#x20;

---

## Data Model

Core entities (engine-only, UI‑agnostic):

* Card(rank:int, suit:enum, color:enum)
* Deck(draw(), remaining:int) + DiscardPile
* Player(id, name, hand:[Card], penalties:int, boatStep:int|none)
* PhaseState(phase, warmupTurn, seriesIndex, exposed:[Card], multiplier:int, boat:{steps[1..4],
  step5:hidden}, waveActive:bool)
* Settings(jackpotEqual:bool, sounds:bool, haptics:bool, language, accessibility flags)&#x20;

---

## Project Structure

/lib
/engine # Pure Dart rules/state; deterministic & testable
/ui # Flutter widgets, screens, navigation
/features
/phase1
/phase2
/phase3
/settings
/onboarding
/l10n # ARB files for i18n (en, ro)
/theme # Light/dark/high-contrast themes
/a11y # Semantics helpers & labels
/test
/engine # Unit tests (rules, transitions, edge cases)
/widgets # Golden tests (stable UI snapshots)
/integration # High-level flows (tutorial, full match)
/assets
/images
/fonts


> The engine layer should have *no Flutter imports* to keep business logic portable and easy to
> test.

---

## Getting Started

### Prerequisites

* Flutter (stable channel) and Dart SDK installed
* Xcode (for iOS) and Android SDK (for Android)

### Install dependencies

bash
flutter pub get

### Recommended tooling

* *Dart analysis & formatting*

  bash
  dart fix --apply
  dart format .
  flutter analyze

* *Golden tests*: ensure platform fonts are stable (CI hints below).

---

## Running & Building

*Run on a device/emulator*

bash
flutter run

*Build release*

bash

# Android

flutter build apk # or: flutter build appbundle

# iOS

flutter build ios # then archive via Xcode if needed


> If you adopt flavors (e.g., dev, prod), add --flavor and corresponding --dart-define flags.

---

## Testing Strategy

The backlog defines acceptance criteria suitable for BDD. Below are examples mapped to the engine
tests and widget goldens.&#x20;

### Unit tests (engine)

* *Phase 1 equality rules (with/without Jackpot):*
  Given a first card is 7, when the player calls Higher and 7 appears, then it is wrong (penalty +1)
  unless *Jackpot=Equal* is enabled and Equal was called.&#x20;

* *Phase 2 series & multipliers:*
  Given series index 0 (multiplier 1) and exposed ranks \[K, 5, 2, 9, J], when a player lays two 5s
  targeting the same opponent, then that opponent’s ledger increments by *+2* and the player may
  still Pass later that turn.&#x20;

* *Phase 3 waves & Step 5 reconstruction:*
  Given at least one Step 5 entrant, when a Step 5 dedicated flip resolves, then discard the five
  boat cards, rebuild *4 up + 1 down*, reset remaining players to Step 1, and start a new wave; if <
  5 cards remain, end Phase 3.&#x20;

Run all unit tests:

bash
flutter test test/engine

### Golden tests (widgets)

Create stable UI snapshots for:

* Phase 1 prompts (all four)
* Phase 2 layouts for each series size
* Boat view emphasizing the *single shared flip*

bash
flutter test test/widgets

# Update baselines intentionally:

flutter test --update-goldens test/widgets

### Integration tests

* *Happy path*: 3 players, default settings → full match through Boat or skip if no entrants.
* *Undo safety*: verify one-step undo cannot revert public information beyond immediate
  action.&#x20;

---

## Accessibility (a11y)

* *Semantics*: Cards labeled like “Ace of Spades”; prompts and status regions are focusable in
  gameplay order.
* *Color: Suits indicated by **shape + label*; don’t rely on red/black alone.
* *Text/Contrast*: Respect OS text scaling; provide a high‑contrast theme.
* *Haptics*: Light for flips, stronger for penalties/step changes (toggle in Settings).&#x20;

Implementation tips:

* Use Semantics, MergeSemantics, and excludeSemantics wisely.
* Verify TalkBack/VoiceOver focus order matches turn flow.
* Provide large‑hit areas for penalty assignment UI.

---

## Localization

* *Languages at launch:* *English (en)* and *Romanian (ro)*; autodetect on first run with in‑app
  toggle.
* Maintain consistent terminology: *“Boat / Barcuța,” “Series,” “Multiplier,” “Wave,” “Step.”*&#x20;

Typical workflow:

bash

# Example using Flutter's gen-l10n

flutter gen-l10n

Add ARB keys for rules, prompts, settings, tutorial steps, and penalty catalog labels.

---

## Settings & Variants

* *Jackpot = Equal* (toggle): In Phase 1 Steps 2 & 3, players may call *Equal; if equality hits, *
  *all other players +1 penalty*; otherwise caller +1.
* *Penalty catalog: Start with a **non‑alcoholic* default; hosts can add/edit/reorder, and assign
  randomly or directly.
* *Turn order & player management*: Reorder, rename, add avatars; show clockwise flow.
* *Game options*: Sounds/haptics, animations on/off, card speed, confirmations for destructive
  actions.&#x20;

---

## Telemetry & Privacy

* *Anonymous* crash and critical rule‑path events only.
* No personal data or gameplay content leaves the device *unless the user opts in*.
* Provide a clear *Privacy* section in Settings with an opt‑in switch and a data summary.&#x20;

---

## Roadmap

The backlog’s *Epics J1–J3* outline quality targets:

* Expand deterministic unit test coverage (Phase 1 equality, Phase 2 multipliers, Phase 3 deck
  exhaustion/rebuild).
* Golden coverage for core screens (Warmup, Series, Boat).
* Stabilize animation timings and semantics order for a11y parity across platforms.&#x20;

Potential next steps:

* Tutorial polish: branching hints based on player mistakes.
* In‑app rulebook diagrams and search.
* Cloud sync (optional, opt‑in) for game stats while preserving privacy constraints.

---

## Glossary

* *Series*: A round in Phase 2 with N exposed middle cards (5→1).
* *Multiplier*: The penalty multiplier tied to the current series (1–5).
* *Wave*: A Boat sub‑round; all remaining entrants must be at Step 1 to start.
* *Step 5*: The final Boat step with a dedicated hidden flip.
* *Jackpot = Equal*: Optional variant that changes equality handling in Phase 1 Steps 2 & 3.&#x20;

---

## Contributing

1. Fork & branch from main (feat/*, fix/*).
2. Keep engine changes covered by deterministic tests.
3. For UI changes, update goldens intentionally (--update-goldens) in a separate commit.
4. Validate a11y (screen reader focus order, contrast, hit targets).
5. Ensure i18n keys exist for new strings (en/ro).

PR checklist:

* [ ] Engine unit tests added/updated
* [ ] Widget goldens updated
* [ ] a11y verified
* [ ] i18n keys and translations updated
* [ ] Changelog entry

---

## License

Choose a license (e.g., MIT) and include it as LICENSE in the repository.

---

### Attribution

This README is derived from and aligned with the internal *“Product Backlog — Epics & User Stories (
Flutter Mobile)”* which specifies Epics A–J, acceptance criteria, and edge cases for Barcuța.&#x20;