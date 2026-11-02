class FirestorePaths {
  // Collections
  static const String games = 'games';
  static const String players = 'players';
  static const String gameCodeReservations = 'gameCodeReservations';

  // Common fields
  static const String id = 'id';

  // Game fields
  static const String code = 'code';
  static const String phase = 'phase';
  static const String deck = 'deck';
  static const String drawIndex = 'drawIndex';
  static const String gameHand = 'gameHand';
  static const String createdAt = 'createdAt';
  static const String maxPlayers = 'maxPlayers';
  static const String playerCount = 'playerCount';
  static const String playerOrder = 'playerOrder';
  static const String currentPlayerIndex = 'currentPlayerIndex';
  static const String currentQuestionIndex = 'currentQuestionIndex';
  static const String phase1LastResults = 'phase1LastResults'; // Map<String, bool>: playerId -> true(correct)/false(wrong)
  static const String currentSeries = 'currentSeries';
  static const String commonTable = 'commonTable';
  static const String discardPile = 'discardPile';
  static const String advanceVotes = 'advanceVotes';
  static const String votingComplete = 'votingComplete'; // Boolean: true when all voted but still in delay
  // Phase 1 specific fields (display)
  static const String formerPlayers = 'formerPlayers'; // List<String>: players who left, for Phase 1 grayed display
  // Phase 3 specific fields
  static const String boatCards = 'boatCards'; // 5 cards: 4 face-up steps + 1 face-down goal
  static const String boatPlayers = 'boatPlayers'; // List of player IDs in the boat
  static const String waveActive = 'waveActive'; // Boolean: true if wave is in progress
  static const String currentFlipCard = 'currentFlipCard'; // Current revealed card for this flip
  static const String currentFlipStep = 'currentFlipStep'; // Which step (1-5) the current flip is for
  static const String step5Dedicated = 'step5Dedicated'; // Boolean: true if next flip is Step 5 only
  static const String revealedCards = 'revealedCards'; // Map<String, int>: stepNumber -> most recent revealed card ID
  static const String phase3Votes = 'phase3Votes'; // Map<String, bool>: playerId -> isHigher choice
  static const String phase3VotingComplete = 'phase3VotingComplete'; // Boolean: true when all voted but still in delay
  static const String phase3FlipId = 'phase3FlipId'; // Incremented for each completed vote round

  // Player fields
  static const String name = 'name';
  static const String hand = 'hand';
  static const String joinedAt = 'joinedAt';
  static const String penalties = 'penalties';
  static const String penaltyRecords = 'penaltyRecords';
  // Phase 3 player fields
  static const String boatStep = 'boatStep'; // Current step in boat (1-5, 0 if not in boat)
}

class GameConstants {
  static const int minPlayers = 2;
  static const int maxPlayers = 8;
}

