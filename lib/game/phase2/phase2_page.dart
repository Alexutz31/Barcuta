import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../generated/l10n.dart';
import '../../constants/app_routes.dart';
import '../../models/playing_card.dart';
import 'phase2_cubit.dart';

class Phase2Page extends StatelessWidget {
  const Phase2Page({super.key, required this.gameId});

  final String gameId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Phase2Cubit(
        gameRepository: context.read(),
        appStateRepository: context.read(),
      )..start(gameId: gameId),
      child: BlocListener<Phase2Cubit, Phase2State>(
        listener: (context, state) {
          state.maybeWhen(
            phase2Complete: () {
              // Navigate to Phase 3
              debugPrint('Phase 2 complete, navigating to Phase 3');
              context.go('${AppRoutes.phase3}?gameId=$gameId');
            },
            error: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message)),
              );
            },
            orElse: () {},
          );
        },
        child: BlocBuilder<Phase2Cubit, Phase2State>(
          builder: (context, state) {
            final s = S.of(context);
            return Scaffold(
              appBar: AppBar(
                title: Text(s.phase2Title),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.exit_to_app),
                    tooltip: s.leaveGame,
                    onPressed: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (ctx) {
                          return AlertDialog(
                            title: Text(s.confirmLeaveGameTitle),
                            content: Text(s.confirmLeaveGameMessage),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(ctx).pop(false),
                                child: Text(s.no),
                              ),
                              ElevatedButton(
                                onPressed: () => Navigator.of(ctx).pop(true),
                                child: Text(s.yes),
                              ),
                            ],
                          );
                        },
                      );
                      if (!context.mounted) return;
                      if (confirm == true) {
                        await context.read<Phase2Cubit>().leaveGame();
                        if (!context.mounted) return;
                        context.go(AppRoutes.home);
                      }
                    },
                  )
                ],
              ),
              body: SafeArea(
                child: state.maybeWhen(
                  viewModel: (vm) => _Phase2Content(vm: vm),
                  waitingForNextPlayer: () => _WaitingForNextPlayer(),
                  seriesComplete: () => _SeriesComplete(),
                  phase2Complete: () => _Phase2Complete(),
                  error: (message) => _ErrorView(message: message),
                  orElse: () => const Center(child: CircularProgressIndicator()),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Phase2Content extends StatefulWidget {
  const _Phase2Content({required this.vm});
  final Phase2ViewModel vm;

  @override
  State<_Phase2Content> createState() => _Phase2ContentState();
}

class _Phase2ContentState extends State<_Phase2Content> {
  int _selectionResetTick = 0;

  void _handleToggleAdvanceVote() {
    setState(() => _selectionResetTick++);
    context.read<Phase2Cubit>().toggleAdvanceVote();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final vm = widget.vm;


    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Large Common Table (most important) - reduced height
          SizedBox(
            height: 200,
            child: _LargeCommonTable(cardIds: vm.commonTable),
          ),

          const SizedBox(height: 8),

          // Vote button centered under common table
          if (vm.seriesInProgress && !vm.waitingForAction) ...[
            Center(
              child: _VotingSection(
                advanceVotes: vm.advanceVotes,
                allPlayers: vm.allPlayers,
                hasVotedToAdvance: vm.hasVotedToAdvance,
                votingComplete: vm.votingComplete,
                onToggleAdvanceVote: _handleToggleAdvanceVote,
              ),
            ),
            const SizedBox(height: 8),
          ],

          // Action status
          if (vm.waitingForAction) ...[
            const Center(child: CircularProgressIndicator()),
            const SizedBox(height: 6),
            Text(s.processingAction, textAlign: TextAlign.center),
            const SizedBox(height: 8),
          ] else if (!vm.seriesInProgress) ...[
            Text(
              s.seriesTransitioning,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 8),
          ],

          // Bottom section - fixed height, no scrolling
          Expanded(
            child: Column(
              children: [
                // Combined hand and playable cards section
                Expanded(
                  child: _CombinedHandSection(
                    selectionResetKey: ValueKey('sel-' + _selectionResetTick.toString()),
                    allPlayers: vm.allPlayers,
                    playableCards: vm.playableCards,
                    seriesInProgress: vm.seriesInProgress,
                    multiplier: vm.currentSeries.multiplier,
                    waitingForAction: vm.waitingForAction,
                    hasVotedToAdvance: vm.hasVotedToAdvance,
                    onPlayMultipleCards: (rankCounts, targetPlayerId) {
                      context.read<Phase2Cubit>().playMultipleCards(
                        rankCounts: rankCounts,
                        targetPlayerId: targetPlayerId,
                      );
                    },
                  ),
                ),

                // My penalties at the very bottom
                _PlayersSection(players: vm.allPlayers),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LargeCommonTable extends StatelessWidget {
  const _LargeCommonTable({required this.cardIds});
  final List<int> cardIds;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Card(
      elevation: 4,
      child: Container(
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // "Common Table" title centered inside
            Text(
              s.commonTable,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 12),

            // Cards display - single row with dynamic sizing
            Expanded(
              child: Center(
                child: cardIds.isEmpty
                    ? Text(
                        'No cards on the common table yet',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontStyle: FontStyle.italic,
                          color: Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      )
                    : LayoutBuilder(
                        builder: (context, constraints) {
                          // Calculate dynamic card size based on available width
                          final availableWidth = constraints.maxWidth - 32; // Account for padding
                          final cardCount = cardIds.length;
                          final totalSpacing = (cardCount - 1) * 8; // 8px spacing between cards
                          final cardWidth = ((availableWidth - totalSpacing) / cardCount).clamp(45.0, 80.0);
                          final cardHeight = cardWidth * 1.4; // Maintain aspect ratio

                          return Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: cardIds.asMap().entries.map((entry) {
                              final index = entry.key;
                              final cardId = entry.value;
                              return Padding(
                                padding: EdgeInsets.only(
                                  right: index < cardIds.length - 1 ? 8 : 0,
                                ),
                                child: _DynamicCardWidget(
                                  card: PlayingCard(id: cardId),
                                  width: cardWidth,
                                  height: cardHeight,
                                ),
                              );
                            }).toList(),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LargeCardWidget extends StatelessWidget {
  const _LargeCardWidget({required this.card});
  final PlayingCard card;

  @override
  Widget build(BuildContext context) {
    final isRed = card.suit.isRed;
    final suitSymbol = _getSuitSymbol(card.suit);
    final rankText = _getRankText(card.rank);

    return Container(
      width: 65,
      height: 90,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black, width: 2),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            rankText,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isRed ? Colors.red : Colors.black,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            suitSymbol,
            style: TextStyle(
              fontSize: 22,
              color: isRed ? Colors.red : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  String _getSuitSymbol(Suit suit) {
    switch (suit) {
      case Suit.hearts:
        return '♥';
      case Suit.diamonds:
        return '♦';
      case Suit.clubs:
        return '♣';
      case Suit.spades:
        return '♠';
    }
  }

  String _getRankText(int rank) {
    switch (rank) {
      case 11:
        return 'J';
      case 12:
        return 'Q';
      case 13:
        return 'K';
      case 14:
        return 'A';
      default:
        return rank.toString();
    }
  }
}

class _DynamicCardWidget extends StatelessWidget {
  const _DynamicCardWidget({
    required this.card,
    required this.width,
    required this.height,
  });

  final PlayingCard card;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final isRed = card.suit.isRed;
    final suitSymbol = _getSuitSymbol(card.suit);
    final rankText = _getRankText(card.rank);

    // Calculate font sizes based on card size
    final rankFontSize = (width * 0.25).clamp(12.0, 24.0);
    final suitFontSize = (width * 0.3).clamp(14.0, 28.0);

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black, width: 2),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            rankText,
            style: TextStyle(
              fontSize: rankFontSize,
              fontWeight: FontWeight.bold,
              color: isRed ? Colors.red : Colors.black,
            ),
          ),
          SizedBox(height: height * 0.02),
          Text(
            suitSymbol,
            style: TextStyle(
              fontSize: suitFontSize,
              color: isRed ? Colors.red : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  String _getSuitSymbol(Suit suit) {
    switch (suit) {
      case Suit.hearts:
        return '♥';
      case Suit.diamonds:
        return '♦';
      case Suit.clubs:
        return '♣';
      case Suit.spades:
        return '♠';
    }
  }

  String _getRankText(int rank) {
    switch (rank) {
      case 11:
        return 'J';
      case 12:
        return 'Q';
      case 13:
        return 'K';
      case 14:
        return 'A';
      default:
        return rank.toString();
    }
  }
}

class _CombinedHandSection extends StatelessWidget {
  const _CombinedHandSection({
    required this.selectionResetKey,
    required this.allPlayers,
    required this.playableCards,
    required this.seriesInProgress,
    required this.multiplier,
    required this.waitingForAction,
    required this.hasVotedToAdvance,
    required this.onPlayMultipleCards,
  });

  final Key selectionResetKey;
  final List<Phase2PlayerInfo> allPlayers;
  final List<PlayableCard> playableCards;
  final bool seriesInProgress;
  final int multiplier;
  final bool waitingForAction;
  final bool hasVotedToAdvance;
  final Function(Map<int, int> rankCounts, String targetPlayerId) onPlayMultipleCards;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final myPlayer = allPlayers.firstWhere((p) => p.isMe);

    return _InteractiveHandDisplay(
      key: selectionResetKey,
      hand: myPlayer.hand.map((cardId) => PlayingCard(id: cardId)).toList(),
      playableCards: playableCards,
      allPlayers: allPlayers,
      seriesInProgress: seriesInProgress,
      waitingForAction: waitingForAction,
      hasVotedToAdvance: hasVotedToAdvance,
      onPlayMultipleCards: onPlayMultipleCards,
    );
  }
}

class _MyHandSection extends StatelessWidget {
  const _MyHandSection({
    required this.allPlayers,
    required this.playableCards,
    required this.seriesInProgress,
    required this.multiplier,
    required this.waitingForAction,
    required this.advanceVotes,
    required this.hasVotedToAdvance,
    required this.onPlayMultipleCards,
    required this.onToggleAdvanceVote,
  });

  final List<Phase2PlayerInfo> allPlayers;
  final List<PlayableCard> playableCards;
  final bool seriesInProgress;
  final int multiplier;
  final bool waitingForAction;
  final List<String> advanceVotes;
  final bool hasVotedToAdvance;
  final Function(Map<int, int> rankCounts, String targetPlayerId) onPlayMultipleCards;
  final VoidCallback onToggleAdvanceVote;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final myPlayer = allPlayers.firstWhere((p) => p.isMe);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(s.myHand, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),

        // Show all my cards
        _MyHandDisplay(hand: myPlayer.hand),

        const SizedBox(height: 16),

        // Playable cards section (show if series is active)
        if (seriesInProgress && !waitingForAction) ...[
          if (playableCards.isNotEmpty) ...[
            Text(s.playableCards, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            _PlayableCardsRow(
              playableCards: playableCards,
              allPlayers: allPlayers,
              multiplier: multiplier,
              hasVotedToAdvance: hasVotedToAdvance,
              onPlayMultipleCards: onPlayMultipleCards,
            ),
            const SizedBox(height: 16),
          ] else ...[
            Text(
              s.noPlayableCards,
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
          ],


        ] else if (!seriesInProgress) ...[
          Text(
            s.waitingForNextSeries,
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          _VotingSection(
            advanceVotes: advanceVotes,
            allPlayers: allPlayers,
            hasVotedToAdvance: hasVotedToAdvance,
            votingComplete: false, // This section is unused anyway
            onToggleAdvanceVote: onToggleAdvanceVote,
          ),
        ],
      ],
    );
  }
}

class _MyHandDisplay extends StatelessWidget {
  const _MyHandDisplay({required this.hand});
  final List<int> hand;

  @override
  Widget build(BuildContext context) {
    if (hand.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            'No cards in hand',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontStyle: FontStyle.italic,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    // Group cards by rank for better display
    final cardsByRank = <int, List<int>>{};
    for (final cardId in hand) {
      final rank = PlayingCard(id: cardId).rank;
      cardsByRank.putIfAbsent(rank, () => []).add(cardId);
    }

    // Sort ranks
    final sortedRanks = cardsByRank.keys.toList()..sort();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // Show cards grouped by rank
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: sortedRanks.map((rank) {
                final cardsOfRank = cardsByRank[rank]!;
                return _RankGroup(
                  rank: rank,
                  cardIds: cardsOfRank,
                );
              }).toList(),
            ),
            const SizedBox(height: 8),
            Text(
              'Total: ${hand.length} cards',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _RankGroup extends StatelessWidget {
  const _RankGroup({
    required this.rank,
    required this.cardIds,
  });

  final int rank;
  final List<int> cardIds;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: cardIds.map((cardId) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: _CardWidget(card: PlayingCard(id: cardId)),
        );
      }).toList(),
    );
  }

  String _getRankText(int rank) {
    switch (rank) {
      case 11:
        return 'J';
      case 12:
        return 'Q';
      case 13:
        return 'K';
      case 14:
        return 'A';
      default:
        return rank.toString();
    }
  }
}

class _PlayableCardsRow extends StatefulWidget {
  const _PlayableCardsRow({
    required this.playableCards,
    required this.allPlayers,
    required this.multiplier,
    required this.hasVotedToAdvance,
    required this.onPlayMultipleCards,
  });

  final List<PlayableCard> playableCards;
  final List<Phase2PlayerInfo> allPlayers;
  final int multiplier;
  final bool hasVotedToAdvance;
  final Function(Map<int, int> rankCounts, String targetPlayerId) onPlayMultipleCards;

  @override
  State<_PlayableCardsRow> createState() => _PlayableCardsRowState();
}

class _PlayableCardsRowState extends State<_PlayableCardsRow> {
  final Set<int> selectedCardRanks = <int>{};

  @override
  void didUpdateWidget(covariant _PlayableCardsRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Clear selections that are no longer playable or when series is not active
    final playableRanks = widget.playableCards.map((pc) => pc.rank).toSet();
    final shouldClearAll = widget.playableCards.isEmpty;
    final hadInvalid = selectedCardRanks.any((r) => !playableRanks.contains(r));
    if (shouldClearAll || hadInvalid) {
      setState(() {
        if (shouldClearAll) {
          selectedCardRanks.clear();
        } else {
          selectedCardRanks.removeWhere((r) => !playableRanks.contains(r));
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final opponents = widget.allPlayers.where((p) => !p.isMe).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Row of playable cards
        if (widget.playableCards.isNotEmpty) ...[
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: widget.playableCards.map((playableCard) {
                final isSelected = selectedCardRanks.contains(playableCard.rank);
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: GestureDetector(
                    onTap: widget.hasVotedToAdvance ? null : () {
                      setState(() {
                        if (isSelected) {
                          selectedCardRanks.remove(playableCard.rank);
                        } else {
                          selectedCardRanks.add(playableCard.rank);
                        }
                      });
                    },
                    child: _PlayableCardWidget(
                      card: PlayingCard(id: playableCard.cardIds.first),
                      isSelected: isSelected,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 8),

          // Show selected cards count
          if (selectedCardRanks.isNotEmpty) ...[
            Text(
              s.selectedCards(selectedCardRanks.length),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.blue,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
          ],

          const SizedBox(height: 8),
        ],

        // Player selection (always visible)
        Text(
          s.selectPlayerToPenalize,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: opponents.map((opponent) {
            final playableRanks = widget.playableCards.map((pc) => pc.rank).toSet();
            final canPlay = !widget.hasVotedToAdvance && selectedCardRanks.any((r) => playableRanks.contains(r)) && widget.playableCards.isNotEmpty;
            return ElevatedButton(
              onPressed: canPlay ? () {
                // Play only ranks that are currently playable, in one request
                final ranks = selectedCardRanks.where((r) => playableRanks.contains(r));
                final Map<int, int> rankCounts = { for (final r in ranks) r: 1 };
                widget.onPlayMultipleCards(rankCounts, opponent.playerId);
                setState(() {
                  selectedCardRanks.clear(); // Reset selection
                });
              } : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: canPlay ? null : Colors.grey.shade300,
              ),
              child: Text(
                opponent.playerName,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _PlayCardOptions extends StatelessWidget {
  const _PlayCardOptions({
    required this.playableCard,
    required this.allPlayers,
    required this.multiplier,
    required this.onPlayCards,
  });

  final PlayableCard playableCard;
  final List<Phase2PlayerInfo> allPlayers;
  final int multiplier;
  final Function(int rank, int count, String targetPlayerId) onPlayCards;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final opponents = allPlayers.where((p) => !p.isMe).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int count = 1; count <= playableCard.count; count++) ...[
          Text(
            s.playCardsOption(count, count * multiplier),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            children: opponents.map((opponent) {
              return ElevatedButton(
                onPressed: () => onPlayCards(
                  playableCard.rank,
                  count,
                  opponent.playerId,
                ),
                child: Text(
                  '${opponent.playerName} (${opponent.penalties})',
                  style: const TextStyle(fontSize: 12),
                ),
              );
            }).toList(),
          ),
          if (count < playableCard.count) const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class _PlayableCardWidget extends StatelessWidget {
  const _PlayableCardWidget({
    required this.card,
    required this.isSelected,
  });

  final PlayingCard card;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final isRed = card.suit.isRed;
    final suitSymbol = _getSuitSymbol(card.suit);
    final rankText = _getRankText(card.rank);

    return Container(
      width: 60,
      height: 85,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: isSelected ? Colors.blue : Colors.black,
          width: isSelected ? 3 : 1,
        ),
        borderRadius: BorderRadius.circular(8),
        boxShadow: isSelected ? [
          BoxShadow(
            color: Colors.blue.withOpacity(0.3),
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ] : [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            rankText,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isRed ? Colors.red : Colors.black,
            ),
          ),
          Text(
            suitSymbol,
            style: TextStyle(
              fontSize: 20,
              color: isRed ? Colors.red : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  String _getSuitSymbol(Suit suit) {
    switch (suit) {
      case Suit.hearts:
        return '♥';
      case Suit.diamonds:
        return '♦';
      case Suit.clubs:
        return '♣';
      case Suit.spades:
        return '♠';
    }
  }

  String _getRankText(int rank) {
    switch (rank) {
      case 11:
        return 'J';
      case 12:
        return 'Q';
      case 13:
        return 'K';
      case 14:
        return 'A';
      default:
        return rank.toString();
    }
  }
}

class _CardWidget extends StatelessWidget {
  const _CardWidget({required this.card});
  final PlayingCard card;

  @override
  Widget build(BuildContext context) {
    final isRed = card.suit.isRed;
    final suitSymbol = _getSuitSymbol(card.suit);
    final rankText = _getRankText(card.rank);

    return Container(
      width: 50,
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            rankText,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isRed ? Colors.red : Colors.black,
            ),
          ),
          Text(
            suitSymbol,
            style: TextStyle(
              fontSize: 16,
              color: isRed ? Colors.red : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  String _getSuitSymbol(Suit suit) {
    switch (suit) {
      case Suit.hearts:
        return '♥';
      case Suit.diamonds:
        return '♦';
      case Suit.clubs:
        return '♣';
      case Suit.spades:
        return '♠';
    }
  }

  String _getRankText(int rank) {
    switch (rank) {
      case 11:
        return 'J';
      case 12:
        return 'Q';
      case 13:
        return 'K';
      case 14:
        return 'A';
      default:
        return rank.toString();
    }
  }
}

class _PlayersSection extends StatelessWidget {
  const _PlayersSection({required this.players});
  final List<Phase2PlayerInfo> players;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    // Find my player info
    final myPlayer = players.firstWhere((p) => p.isMe);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.myPenaltiesThisRound, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),

            // Show only my penalty records for this series (consolidated by player)
            if (myPlayer.penaltyRecords.isNotEmpty) ...[
              ..._consolidatePenaltyRecords(myPlayer.penaltyRecords).entries.map((entry) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(
                    '${entry.key}: +${entry.value}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.red,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }),
            ] else ...[
              Text(
                s.noPenaltiesThisRound,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.green,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Consolidate penalty records by player name, summing up the amounts
  Map<String, int> _consolidatePenaltyRecords(List<PenaltyRecord> records) {
    final consolidated = <String, int>{};
    for (final record in records) {
      consolidated[record.fromPlayerName] = (consolidated[record.fromPlayerName] ?? 0) + record.amount;
    }
    return consolidated;
  }
}

class _WaitingForNextPlayer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 16),
          Text(s.waitingForNextPlayer),
        ],
      ),
    );
  }
}

class _SeriesComplete extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle, size: 64, color: Colors.green),
          const SizedBox(height: 16),
          Text(s.seriesComplete, style: Theme.of(context).textTheme.headlineSmall),
        ],
      ),
    );
  }
}

class _Phase2Complete extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle, size: 64, color: Colors.green),
          const SizedBox(height: 16),
          Text(s.phase2Complete, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => context.go(AppRoutes.home),
            child: Text(S.of(context).backToHome),
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error, size: 64, color: Colors.red),
          const SizedBox(height: 16),
          Text(s.error, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => context.go(AppRoutes.home),
            child: Text(s.backToHome),
          ),
        ],
      ),
    );
  }
}

class _VotingSection extends StatelessWidget {
  const _VotingSection({
    required this.advanceVotes,
    required this.allPlayers,
    required this.hasVotedToAdvance,
    required this.onToggleAdvanceVote,
    this.votingComplete = false,
  });

  final List<String> advanceVotes;
  final List<Phase2PlayerInfo> allPlayers;
  final bool hasVotedToAdvance;
  final VoidCallback onToggleAdvanceVote;
  final bool votingComplete;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Column(
      children: [
        // Show voting status if there are any votes
        if (advanceVotes.isNotEmpty) ...[
          Text(
            votingComplete
              ? s.allVotedAdvancing
              : s.playersVotedToAdvance(advanceVotes.length, allPlayers.length),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: votingComplete ? Colors.orange : null,
              fontWeight: votingComplete ? FontWeight.bold : null,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),

          // Show who voted
          Wrap(
            spacing: 8,
            children: allPlayers.map((player) {
              final hasVoted = advanceVotes.contains(player.playerId);
              return Chip(
                label: Text(player.playerName),
                backgroundColor: hasVoted ? Colors.green.shade100 : Colors.grey.shade200,
                side: BorderSide(
                  color: hasVoted ? Colors.green : Colors.grey,
                  width: 1,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
        ],

        // Vote button (disabled during delay)
        ElevatedButton.icon(
          onPressed: votingComplete ? null : onToggleAdvanceVote,
          icon: Icon(hasVotedToAdvance ? Icons.check_circle : Icons.circle_outlined),
          label: Text(hasVotedToAdvance ? s.cancelAdvanceVote : s.voteToAdvance),
          style: ElevatedButton.styleFrom(
            backgroundColor: votingComplete
              ? Colors.grey
              : (hasVotedToAdvance ? Colors.orange : Colors.green),
            foregroundColor: Colors.white,
          ),
        ),
      ],
    );
  }
}

class _InteractiveHandDisplay extends StatefulWidget {
  const _InteractiveHandDisplay({
    super.key,
    required this.hand,
    required this.playableCards,
    required this.allPlayers,
    required this.seriesInProgress,
    required this.waitingForAction,
    required this.hasVotedToAdvance,
    required this.onPlayMultipleCards,
  });

  final List<PlayingCard> hand;
  final List<PlayableCard> playableCards;
  final List<Phase2PlayerInfo> allPlayers;
  final bool seriesInProgress;
  final bool waitingForAction;
  final bool hasVotedToAdvance;
  final Function(Map<int, int> rankCounts, String targetPlayerId) onPlayMultipleCards;

  @override
  State<_InteractiveHandDisplay> createState() => _InteractiveHandDisplayState();
}

class _InteractiveHandDisplayState extends State<_InteractiveHandDisplay> {
  final Set<int> selectedCardIds = <int>{};
  bool hasInteractedWithPlayableCard = false;
  @override
  void didUpdateWidget(covariant _InteractiveHandDisplay oldWidget) {
    super.didUpdateWidget(oldWidget);
    final playableIds = widget.playableCards.expand((pc) => pc.cardIds).toSet();
    final shouldClearAll = !widget.seriesInProgress;
    final hadInvalid = selectedCardIds.any((id) => !playableIds.contains(id));
    if (shouldClearAll || hadInvalid) {
      setState(() {
        if (shouldClearAll) {
          selectedCardIds.clear();
        } else {
          selectedCardIds.removeWhere((id) => !playableIds.contains(id));
        }
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final opponents = widget.allPlayers.where((p) => !p.isMe).toList();

    // Get playable ranks
    final playableRanks = widget.playableCards.map((pc) => pc.rank).toSet();
    final playableIds = widget.playableCards.expand((pc) => pc.cardIds).toSet();

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 300),
        child: Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Cards display - show all individual cards
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: widget.hand.map((card) {
                    final isPlayable = playableIds.contains(card.id) &&
                                     widget.seriesInProgress &&
                                     !widget.waitingForAction &&
                                     !widget.hasVotedToAdvance;
                    final isSelected = selectedCardIds.contains(card.id);
                    final showHint = isPlayable && !hasInteractedWithPlayableCard;

                    return GestureDetector(
                      onTap: isPlayable ? () {
                        setState(() {
                          if (isSelected) {
                            selectedCardIds.remove(card.id);
                          } else {
                            selectedCardIds.add(card.id);
                            hasInteractedWithPlayableCard = true; // Hide hints after first interaction
                          }
                        });
                      } : null,
                      child: _IndividualHandCardWidget(
                        card: card,
                        isPlayable: isPlayable,
                        isSelected: isSelected,
                        showHint: showHint,
                      ),
                    );
                  }).toList(),
                ),

                // Section title
                const SizedBox(height: 6),
                Text(
                  'My Hand',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),

                // Show selected cards count and player selection
                if (selectedCardIds.any((id) => playableIds.contains(id)) && widget.seriesInProgress && !widget.waitingForAction && !widget.hasVotedToAdvance) ...[
                  const SizedBox(height: 6),

                  Text(
                    s.selectedCards(selectedCardIds.length),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.blue,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 4),

                  Text(
                    s.selectPlayerToPenalize,
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 4),

                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    alignment: WrapAlignment.center,
                    children: opponents.map((opponent) {
                      return ElevatedButton(
                        onPressed: widget.hasVotedToAdvance ? null : () {
                          // Play selected cards grouped by rank
                          final selectedPlayableIds = selectedCardIds.where((id) => playableIds.contains(id));
                          final Map<int, int> rankCounts = {};
                          for (final id in selectedPlayableIds) {
                            final r = PlayingCard(id: id).rank;
                            rankCounts[r] = (rankCounts[r] ?? 0) + 1;
                          }
                          widget.onPlayMultipleCards(rankCounts, opponent.playerId);
                          setState(() {
                            selectedCardIds.clear(); // Reset selection
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          minimumSize: const Size(0, 32),
                        ),
                        child: Text(
                          opponent.playerName,
                          style: const TextStyle(fontSize: 12),
                        ),
                      );
                    }).toList(),
                  ),
                ] else if (widget.seriesInProgress && !widget.waitingForAction && playableRanks.isNotEmpty && !hasInteractedWithPlayableCard && !widget.hasVotedToAdvance) ...[
                  const SizedBox(height: 4),
                  Text(
                    s.tapPlayableCards,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontStyle: FontStyle.italic,
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _IndividualHandCardWidget extends StatelessWidget {
  const _IndividualHandCardWidget({
    required this.card,
    required this.isPlayable,
    required this.isSelected,
    required this.showHint,
  });

  final PlayingCard card;
  final bool isPlayable;
  final bool isSelected;
  final bool showHint;

  @override
  Widget build(BuildContext context) {
    final isRed = card.suit.isRed;
    final suitSymbol = _getSuitSymbol(card.suit);
    final rankText = _getRankText(card.rank);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      transform: Matrix4.identity()
        ..translate(0.0, showHint ? -4.0 : 0.0), // Subtle hint elevation
      child: Container(
        width: 50,
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: isSelected
                ? Colors.blue
                : Colors.black,
            width: isSelected ? 3 : 2,
          ),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(showHint ? 0.25 : 0.2),
              blurRadius: showHint ? 5 : 4,
              offset: Offset(0, showHint ? 2 : 1),
            ),
            if (isSelected) ...[
              BoxShadow(
                color: Colors.blue.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 0),
              ),
            ],
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              rankText,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: isRed ? Colors.red : Colors.black,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              suitSymbol,
              style: TextStyle(
                fontSize: 16,
                color: isRed ? Colors.red : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getSuitSymbol(Suit suit) {
    switch (suit) {
      case Suit.hearts:
        return '♥';
      case Suit.diamonds:
        return '♦';
      case Suit.clubs:
        return '♣';
      case Suit.spades:
        return '♠';
    }
  }

  String _getRankText(int rank) {
    switch (rank) {
      case 11:
        return 'J';
      case 12:
        return 'Q';
      case 13:
        return 'K';
      case 14:
        return 'A';
      default:
        return rank.toString();
    }
  }
}


