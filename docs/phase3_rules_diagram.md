# Phase 3 (Boat) Rules Flow Diagram

## Initial Setup
```
New Deck (52 cards) → Deal 5 cards for boat construction
┌─────┬─────┬─────┬─────┬─────┐
│ S1  │ S2  │ S3  │ S4  │ S5  │
│ 7♠  │ J♥  │ 3♣  │ K♦  │ ?♠  │ ← Goal card (face down)
└─────┴─────┴─────┴─────┴─────┘
  ↑     ↑     ↑     ↑     ↑
Face  Face  Face  Face  Hidden
 Up    Up    Up    Up
```

## Example Scenario: 2 Players

### Wave 1 - Step 1
```
Both players at Step 1 → Vote Higher/Lower vs 7♠
Player 1: Higher ✓    Player 2: Higher ✓
Card revealed: 9♦ (placed below Step 1)

┌─────┐
│ 7♠  │ ← Reference card
└─────┘
│ 9♦  │ ← Revealed card
└─────┘

Result: Both correct → Both advance to Step 2
```

### Wave 1 - Step 2
```
Both players at Step 2 → Vote Higher/Lower vs J♥
Player 1: Lower ✓     Player 2: Higher ✗
Card revealed: 8♣ (placed below Step 2)

┌─────┐
│ J♥  │ ← Reference card
└─────┘
│ 8♣  │ ← Revealed card
└─────┘

Result: Player 1 advances to Step 3, Player 2 returns to Step 1
```

### Wave 1 - Step 3 (Solo)
```
Only Player 1 at Step 3 → Votes Higher/Lower vs 3♣
Player 1: Higher ✗
Card revealed: 2♥ (placed below Step 3)

┌─────┐
│ 3♣  │ ← Reference card
└─────┘
│ 2♥  │ ← Revealed card
└─────┘

Wait 3 seconds for players to see result...
Result: Player 1 incorrect → Returns to Step 1
```

### Wave 1 - Reset
```
All players back at Step 1 → Discard revealed cards
┌─────┬─────┬─────┬─────┬─────┐
│ 7♠  │ J♥  │ 3♣  │ K♦  │ ?♠  │
└─────┴─────┴─────┴─────┴─────┘

Discarded: 9♦, 8♣, 2♥
Both players can vote again for new wave
```

## Step 5 (Goal) Special Rules

### Player Reaches Step 5
```
Player 1 reaches Step 5 → Votes Higher/Lower against the hidden Goal
All Step 5 players vote together → A new comparison card is revealed from the remaining deck
Then the hidden Goal card is revealed

Example:
Hidden Goal: A♠ (14)
Player 1 voted: Higher ✗
Comparison card revealed: K♦ (13)

┌─────┐
│ A♠  │ ← Goal card (revealed)
└─────┘
│ K♦  │ ← Comparison card
└─────┘

Result: Player 1 incorrect → Takes a penalty and returns to Step 1
Boat is reconstructed after every Step 5 Goal reveal, whether the guess was right or wrong
All remaining players reset to Step 1; escaped players leave the boat
```

### Boat Reconstruction After Step 5
```
Old boat discarded → Deal new 5 cards from remaining deck
┌─────┬─────┬─────┬─────┬─────┐
│ 5♦  │ 9♠  │ Q♣  │ 4♥  │ ?♦  │ ← New boat
└─────┴─────┴─────┴─────┴─────┘

All remaining players reset to Step 1
```

### Player Escapes (Wins)
```
Player reaches Step 5 and guesses correctly:
Hidden Goal: 6♣ (6)
Player voted: Lower ✓
Comparison card: 10♥ (10)

Result: Player escapes boat (wins Phase 3)
Remaining players continue with reconstructed boat
```

## Key Rules Summary

1. **Voting**: On Steps 1–4, all players at the highest occupied step vote together; players at lower steps wait. Step 1 is active when it is the highest occupied step. On Step 5, only Step-5 players vote together.
2. **Reveal Timing**: Card revealed immediately after all votes cast
3. **Delay**: 3-second delay AFTER reveal before next action
4. **Deck Management**: No shuffling, cards discarded after use
5. **Step 5**: Only Step 5 players vote together against the hidden Goal. Reveal one comparison card, then reveal the Goal. Rebuild the boat after every Goal reveal.
6. **Victory**: Correct Step 5 guess = escape boat (win)
7. **Wave Reset**: When all remaining players return to Step 1, discard the revealed comparison cards and reuse the same boat for the next wave

## Flow States
```
┌─────────────┐    ┌──────────────┐    ┌─────────────┐
│ Players     │───▶│ All Vote     │───▶│ Card        │
│ at Steps    │    │ Higher/Lower │    │ Revealed    │
└─────────────┘    └──────────────┘    └─────────────┘
                                              │
                                              ▼
┌─────────────┐    ┌──────────────┐    ┌─────────────┐
│ Next Wave   │◀───│ 3 Second     │◀───│ Process     │
│ or Rebuild  │    │ Delay        │    │ Results     │
└─────────────┘    └──────────────┘    └─────────────┘
```
