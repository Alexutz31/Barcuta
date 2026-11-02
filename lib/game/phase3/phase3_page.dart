import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../constants/app_routes.dart';
import '../../generated/l10n.dart';
import '../../models/playing_card.dart';
import 'phase3_cubit.dart';

class Phase3Page extends StatelessWidget {
  const Phase3Page({super.key, required this.gameId});

  final String gameId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Phase3Cubit(
        gameRepository: context.read(),
        appStateRepository: context.read(),
      )..start(gameId: gameId),
      child: BlocListener<Phase3Cubit, Phase3State>(
        listener: (context, state) {
          state.maybeWhen(
            phase3Complete: () {
              // Navigate back to home or show completion screen
              debugPrint('Phase 3 complete');
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(S.of(context).phase3Complete)),
              );
            },
            error: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message)),
              );
            },
            orElse: () {},
          );
        },
        child: BlocBuilder<Phase3Cubit, Phase3State>(
          builder: (context, state) {
            final s = S.of(context);
            return Scaffold(
              appBar: AppBar(
                title: Text(s.phase3Title),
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
                        await context.read<Phase3Cubit>().leaveGame();
                        if (!context.mounted) return;
                        context.go(AppRoutes.home);
                      }
                    },
                  )
                ],
              ),
              body: SafeArea(
                child: state.maybeWhen(
                  viewModel: (vm) => _Phase3Content(vm: vm),
                  enteringBoat: () => _EnteringBoat(),
                  waitingForWave: () => _WaitingForWave(),
                  phase3Complete: () => _Phase3Complete(),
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

class _Phase3Content extends StatelessWidget {
  const _Phase3Content({required this.vm});
  final Phase3ViewModel vm;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Boat visualization
          _BoatVisualization(
            boatState: vm.boatState,
            myCurrentStep: vm.myCurrentStep,
            currentPlayedStep: _getCurrentPlayedStep(vm),
          ),

          const SizedBox(height: 16),

          // Status message
          if (vm.statusMessage != null) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceVariant,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                vm.statusMessage!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            const SizedBox(height: 16),
          ],

          // Voting status
          if (vm.boatState.phase3Votes.isNotEmpty && !vm.boatState.phase3VotingComplete) ...[
            _VotingStatus(votes: vm.boatState.phase3Votes),
            const SizedBox(height: 16),
          ],



          // Action buttons
          if (vm.canMakeChoice && !vm.waitingForAction) ...[
            _ChoiceButtons(
              onHigher: () => context.read<Phase3Cubit>().makeChoice(isHigher: true),
              onLower: () => context.read<Phase3Cubit>().makeChoice(isHigher: false),
              referenceCard: _getReferenceCard(vm),
              showGoalReference: vm.boatState.step5Dedicated && vm.myCurrentStep == 5,
            ),
            const SizedBox(height: 16),
          ] else if (vm.waitingForAction) ...[
            const Center(child: CircularProgressIndicator()),
            const SizedBox(height: 16),
          ],

          const Spacer(),

          // Players section at bottom with dynamic height
          _PlayersSection(players: vm.allPlayers, boatState: vm.boatState),
        ],
      ),
    );
  }

  int? _getReferenceCard(Phase3ViewModel vm) {
    if (vm.myCurrentStep == null || vm.boatState.stepCards.isEmpty) {
      return null;
    }

    if (vm.boatState.step5Dedicated && vm.myCurrentStep == 5) {
      return null; // The hidden Goal is rendered separately by _ChoiceButtons.
    } else if (vm.myCurrentStep! >= 1 && vm.myCurrentStep! <= 4) {
      return vm.boatState.stepCards[vm.myCurrentStep! - 1]; // Step card (0-indexed)
    }

    return null;
  }

  int? _getCurrentPlayedStep(Phase3ViewModel vm) {
    // If a flip is currently associated with a step, prefer that
    final flipStep = vm.boatState.currentFlipStep;
    if (flipStep != null) return flipStep;

    // If step 5 dedicated mode is on, highlight Goal
    if (vm.boatState.step5Dedicated) return 5;

    // Otherwise, highlight the highest step among boat players (1..4)
    int highest = 0;
    for (final p in vm.allPlayers) {
      if (p.boatStep > 0 && p.boatStep <= 4) {
        if (p.boatStep > highest) highest = p.boatStep;
      }
    }
    return highest == 0 ? null : highest;
  }

}

class _BoatVisualization extends StatelessWidget {
  const _BoatVisualization({
    required this.boatState,
    required this.myCurrentStep,
    required this.currentPlayedStep,
  });

  final BoatState boatState;
  final int? myCurrentStep;
  final int? currentPlayedStep;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Card(
      elevation: 4,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // "The Boat" title centered inside
            Text(
              s.theBoat,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 12),

            // Cards display - single row with dynamic sizing (like common table)
            Center(
              child: boatState.stepCards.isEmpty
                  ? Text(
                      'Setting up the boat...',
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
                        const cardCount = 5; // Always 5 cards in boat
                        const totalSpacing = 4 * 8; // 8px spacing between cards
                        final cardWidth = ((availableWidth - totalSpacing) / cardCount).clamp(45.0, 80.0);
                        final cardHeight = cardWidth * 1.4; // Maintain aspect ratio

                        // Fixed content height: fits two rows of cards (main + revealed) + labels/spacings
                        // Reserve enough space for two rows of cards plus labels/spacings.
final fixedContentHeight = cardHeight * 2 + 72;

                        return SizedBox(
                          height: fixedContentHeight,
                          child: Column(
                            children: [
                              // Step labels
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  for (int i = 0; i < 5; i++) ...[
                                    SizedBox(
                                      width: cardWidth,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                                        decoration: (currentPlayedStep == i + 1)
                                            ? BoxDecoration(
                                                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.08),
                                                borderRadius: BorderRadius.circular(12),
                                                border: Border.all(color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.6)),
                                              )
                                            : null,
                                        child: Text(
                                          i == 4 ? s.stepGoal : s.step((i + 1).toString()),
                                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                    ),
                                    if (i < 4) const SizedBox(width: 8),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 8),
                              // Cards row
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  for (int i = 0; i < 5; i++) ...[
                                    _BoatStepCard(
                                      stepNumber: i + 1,
                                      cardId: boatState.stepCards.length > i ? boatState.stepCards[i] : null,
                                      isMyPosition: myCurrentStep == i + 1,
                                      isFaceUp: i < 4 ||
                                          (i == 4 && boatState.revealedCards.containsKey('goal')),
                                      width: cardWidth,
                                      height: cardHeight,
                                      revealedCard: boatState.revealedCards[(i + 1).toString()],
                                      currentFlipCard: boatState.currentFlipStep == i + 1 ? boatState.currentFlipCard : null,
                                      waveActive: boatState.waveActive,
                                      hasActiveVotes: boatState.phase3Votes.isNotEmpty,
                                    ),
                                    if (i < 4) const SizedBox(width: 8),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),


        ],
      ),
      ),
    );
  }
}

class _PlayersSection extends StatelessWidget {
  const _PlayersSection({required this.players, required this.boatState});
  final List<Phase3PlayerInfo> players;
  final BoatState boatState;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    // Determine whether we should show per-player results for the latest flip
    final showFlipResults = boatState.phase3VotingComplete && boatState.currentFlipCard != null;

    // Only show players that are currently in the boat (boatStep > 0)
    final activePlayers = players.where((p) => p.boatStep > 0).toList(growable: false);
    if (activePlayers.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            s.playersInBoat,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          LayoutBuilder(
            builder: (context, constraints) {
              // Determine max step among active boat players
              final highestStep = activePlayers
                  .fold<int>(0, (acc, p) => p.boatStep > acc ? p.boatStep : acc);

              // Responsive width: aim for up to 4 columns
              final itemWidth = (constraints.maxWidth - 3 * 12) / 4; // 4 items per row, 12px gaps
              const itemHeight = 56.0;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  for (final p in activePlayers)
                    SizedBox(
                      width: itemWidth.clamp(100.0, 220.0),
                      height: itemHeight,
                      child: _PlayerChip(
                        player: p,
                        boatState: boatState,
                        showFlipResults: showFlipResults,
                        highestStep: highestStep,
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 8),
          SafeArea(top: false, child: SizedBox.shrink()),
        ],
      ),
    );
  }
}

class _PlayerChip extends StatelessWidget {
  const _PlayerChip({
    required this.player,
    required this.boatState,
    required this.showFlipResults,
    required this.highestStep,
  });

  final Phase3PlayerInfo player;
  final BoatState boatState;
  final bool showFlipResults;
  final int highestStep;

  Color _statusColor(BuildContext context) {
    // Not in boat: gray
    if (player.boatStep <= 0) {
      return Colors.grey.shade300;
    }

    // During flip results window: color voters green/red based on correctness
    if (showFlipResults) {
      final vote = boatState.phase3Votes[player.playerId];
      if (vote != null && boatState.currentFlipCard != null) {
        final isHigher = vote;
        // Determine reference card consistent with repository logic
        final bool step5 = boatState.step5Dedicated;
        int referenceCardId;
        if (step5) {
          referenceCardId = boatState.stepCards.length >= 5 ? boatState.stepCards[4] : boatState.stepCards.last;
        } else {
          final stepIndex = (player.boatStep - 1).clamp(0, boatState.stepCards.length - 1);
          referenceCardId = boatState.stepCards[stepIndex];
        }
        final refRank = PlayingCard(id: referenceCardId).rank;
        final revealedRank = PlayingCard(id: boatState.currentFlipCard!).rank;
        bool correct = isHigher ? revealedRank > refRank : revealedRank < refRank;
        if (revealedRank == refRank) correct = false; // ties are incorrect
        return correct ? Colors.green.shade300 : Colors.red.shade300;
      }
    }

    // Persist red for players who dropped to step 1 while others are at higher steps
    if (player.boatStep == 1 && highestStep > 1) {
      return Colors.red.shade100; // subtle red while waiting for next wave
    }

    // Default for active boat players: white
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final bg = _statusColor(context);
    final borderColor = player.isMe ? Theme.of(context).colorScheme.primary : Colors.grey.shade400;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Icon(
            player.boatStep > 0 ? Icons.directions_boat_filled : Icons.person_off,
            size: 16,
            color: player.boatStep > 0 ? Colors.blueGrey : Colors.grey,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              player.isMe ? '${player.playerName} (You)' : player.playerName,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: player.isMe ? FontWeight.bold : FontWeight.w500,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EnteringBoat extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 16),
          Text(s.enteringBoat, style: Theme.of(context).textTheme.headlineSmall),
        ],
      ),
    );
  }
}

class _WaitingForWave extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.waves, size: 64, color: Colors.blue),
          const SizedBox(height: 16),
          Text(s.waitingForWave, style: Theme.of(context).textTheme.headlineSmall),
        ],
      ),
    );
  }
}

class _Phase3Complete extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.celebration, size: 64, color: Colors.green),
          const SizedBox(height: 16),
          Text(s.phase3Complete, style: Theme.of(context).textTheme.headlineSmall),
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

// Simple playing card widget for display
class PlayingCardWidget extends StatelessWidget {
  const PlayingCardWidget({super.key, required this.card});
  final PlayingCard card;

  @override
  Widget build(BuildContext context) {
    final isRed = card.suit.isRed;
    final suitSymbol = _getSuitSymbol(card.suit);
    final rankText = _getRankText(card.rank);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            rankText,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: isRed ? Colors.red : Colors.black,
            ),
          ),
          Text(
            suitSymbol,
            style: TextStyle(
              fontSize: 12,
              color: isRed ? Colors.red : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

String _getSuitSymbol(Suit suit) {
  switch (suit) {
    case Suit.clubs:
      return '♣';
    case Suit.diamonds:
      return '♦';
    case Suit.hearts:
      return '♥';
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

class _VotingStatus extends StatelessWidget {
  const _VotingStatus({required this.votes});

  final Map<String, bool> votes;

  @override
  Widget build(BuildContext context) {
    if (votes.isEmpty) return const SizedBox.shrink();

    final s = S.of(context);
    final higherVotes = votes.values.where((v) => v).length;
    final lowerVotes = votes.length - higherVotes;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _VotePill(
          icon: Icons.arrow_upward_rounded,
          color: Colors.green,
          count: higherVotes,
          semanticsLabel: s.higher,
        ),
        const SizedBox(width: 8),
        _VotePill(
          icon: Icons.arrow_downward_rounded,
          color: Colors.red,
          count: lowerVotes,
          semanticsLabel: s.lower,
        ),
      ],
    );
  }
}

class _VotePill extends StatelessWidget {
  const _VotePill({
    required this.icon,
    required this.color,
    required this.count,
    required this.semanticsLabel,
  });

  final IconData icon;
  final Color color;
  final int count;
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      label: '$semanticsLabel: $count',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.60)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 4),
            Text(
              '$count',
              style: theme.textTheme.labelLarge?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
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
}


class _PlaceholderCard extends StatelessWidget {
  const _PlaceholderCard({required this.width, required this.height});
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.grey.shade100, // subtle background
          border: Border.all(color: Colors.grey.shade300, width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: CustomPaint(
          painter: _HatchPainter(color: Colors.black12, spacing: 8, strokeWidth: 1.5),
          size: Size(width, height),
        ),
      ),
    );
  }
}

class _HatchPainter extends CustomPainter {
  _HatchPainter({required this.color, required this.spacing, required this.strokeWidth});
  final Color color;
  final double spacing;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth;

    // Diagonal lines from left-bottom to right-top
    for (double x = -size.height; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, size.height), Offset(x + size.height, 0), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _HatchPainter oldDelegate) => false;
}

class _BoatStepCard extends StatelessWidget {
  const _BoatStepCard({
    required this.stepNumber,
    required this.cardId,
    required this.isMyPosition,
    required this.isFaceUp,
    required this.width,
    required this.height,
    this.revealedCard,
    this.currentFlipCard,
    required this.waveActive,
    required this.hasActiveVotes,
  });

  final int stepNumber;
  final int? cardId;
  final bool isMyPosition;
  final bool isFaceUp;
  final double width;
  final double height;
  final int? revealedCard;
  final int? currentFlipCard;
  final bool waveActive;
  final bool hasActiveVotes;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Main step card
        Stack(
          children: [
            Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.transparent,
                  width: 0,
                ),
              ),
              child: cardId != null
                  ? isFaceUp
                      ? _DynamicCardWidget(
                          card: PlayingCard(id: cardId!),
                          width: width,
                          height: height,
                        )
                      : Container(
                          width: width,
                          height: height,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade800,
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
                          child: const Center(
                            child: Icon(
                              Icons.help_outline,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        )
                  : Container(
                      width: width,
                      height: height,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        border: Border.all(color: Colors.grey, width: 2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
            ),
            // "YOU" indicator
            if (isMyPosition)
              Positioned(
                bottom: -8,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.white, width: 1),
                    ),
                    child: Text(
                      'YOU',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),

        // Revealed area: show card if available, otherwise placeholder
        const SizedBox(height: 8),
        (currentFlipCard != null || (revealedCard != null && waveActive))
              ? _DynamicCardWidget(
                  card: PlayingCard(id: currentFlipCard ?? revealedCard!),
                  width: width,
                  height: height,
                )
              : _PlaceholderCard(width: width, height: height),

        if (currentFlipCard != null || (revealedCard != null && waveActive)) ...[
          const SizedBox(height: 4),
          Text(
            currentFlipCard != null ? 'Current' : 'Last Revealed',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: currentFlipCard != null ? Colors.orange : Colors.grey.shade600,
              fontWeight: FontWeight.bold,
              fontSize: 9,
            ),
          ),
        ],
      ],
    );
  }
}

class _ChoiceButtons extends StatelessWidget {
  const _ChoiceButtons({
    required this.onHigher,
    required this.onLower,
    required this.referenceCard,
    this.showGoalReference = false,
  });

  final VoidCallback onHigher;
  final VoidCallback onLower;
  final int? referenceCard;
  final bool showGoalReference;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Column(
      children: [
        Text(
          s.makeChoice,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        if (referenceCard != null || showGoalReference) ...[
          Text(
            'Reference Card:',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          if (showGoalReference)
            _GoalCardBack(width: 50, height: 70)
          else
            _DynamicCardWidget(
              card: PlayingCard(id: referenceCard!),
              width: 50,
              height: 70,
            ),
          const SizedBox(height: 12),
        ],
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: onHigher,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: Text(s.higher),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: onLower,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: Text(s.lower),
              ),
            ),
          ],
        ),
      ],
    );
  }
}


class _GoalCardBack extends StatelessWidget {
  const _GoalCardBack({required this.width, required this.height});
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.blue.shade800,
        border: Border.all(color: Colors.black, width: 2),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Center(
        child: Icon(
          Icons.help_outline,
          color: Colors.white,
          size: 24,
        ),
      ),
    );
  }
}


