import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../generated/l10n.dart';
import '../../constants/app_routes.dart';
import '../../models/playing_card.dart';
import 'phase1_cubit.dart';

class Phase1Page extends StatefulWidget {
  const Phase1Page({super.key, required this.gameId});

  final String gameId;

  @override
  State<Phase1Page> createState() => _Phase1PageState();
}

class _Phase1PageState extends State<Phase1Page> {
  Phase1ViewModel? _lastViewModel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Phase1Cubit(
        gameRepository: context.read(),
        appStateRepository: context.read(),
      )..start(gameId: widget.gameId),
      child: BlocListener<Phase1Cubit, Phase1State>(
        listener: (context, state) async {
          state.maybeWhen(
            phase1Complete: () async {
              // Give players time to see the final result before moving on
              // Using same 3-second delay as Phase 2 to Phase 3 transition for consistency
              await Future.delayed(const Duration(seconds: 3));
              if (!context.mounted) return;
              debugPrint('Phase 1 complete, navigating to Phase 2');
              context.go('${AppRoutes.phase2}?gameId=${widget.gameId}');
            },
            error: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message)),
              );
            },
            orElse: () {},
          );
        },
        child: BlocBuilder<Phase1Cubit, Phase1State>(
          builder: (context, state) {
            final s = S.of(context);

            // Store the last viewModel when we get one
            state.maybeWhen(
              viewModel: (vm) => _lastViewModel = vm,
              orElse: () {},
            );

            return Scaffold(
              appBar: AppBar(
                title: Text(s.phase1Title),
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
                        await context.read<Phase1Cubit>().leaveGame();
                        if (!context.mounted) return;
                        context.go(AppRoutes.home);
                      }
                    },
                  )
                ],
              ),
              body: SafeArea(
                child: state.maybeWhen(
                  viewModel: (vm) => _Phase1Content(vm: vm),
                  waitingForNextPlayer: () => _WaitingForNextPlayer(),
                  // Keep showing the last view model during phase complete
                  // The BlocListener handles the delayed navigation
                  phase1Complete: () => _lastViewModel != null
                    ? _Phase1Content(vm: _lastViewModel!, transitioningToPhase2: true)
                    : _WaitingForNextPlayer(),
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

class _Phase1Content extends StatelessWidget {
  const _Phase1Content({required this.vm, this.transitioningToPhase2 = false});
  final Phase1ViewModel vm;
  final bool transitioningToPhase2;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Question card
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Text(
                    s.questionNumber(vm.questionNumber),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _getQuestionText(context, vm.currentQuestion),
                    style: Theme.of(context).textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    (transitioningToPhase2 || vm.waitingForAnswer)
                        ? s.phase1Completed
                        : (vm.isMyTurn ? s.yourTurn : s.playerTurn(vm.currentPlayerName)),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: (transitioningToPhase2 || vm.waitingForAnswer)
                          ? Colors.orange
                          : (vm.isMyTurn ? Colors.green : Colors.orange),
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // All players' cards in grid
          Expanded(
            child: _AllPlayersCardsGrid(
              playersCards: vm.allPlayersCards,
              myPlayerId: vm.currentPlayerId,
            ),
          ),

          const SizedBox(height: 12),

          // Answer buttons (only show if it's my turn and not transitioning)
          if (!transitioningToPhase2 && vm.isMyTurn && !vm.waitingForAnswer) ...[
            _AnswerButtons(
              question: vm.currentQuestion,
              onAnswer: (answer) => _handleAnswer(context, vm.currentQuestion, answer),
            ),
          ] else if (vm.waitingForAnswer) ...[
            const Center(child: CircularProgressIndicator()),
            const SizedBox(height: 8),
            Text(s.processingAnswer, textAlign: TextAlign.center),
          ] else if (transitioningToPhase2) ...[
            const Center(child: CircularProgressIndicator()),
            const SizedBox(height: 8),
            Text(s.preparingForPhase2, textAlign: TextAlign.center),
          ] else ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                s.waitingForPlayerAnswer(vm.currentPlayerName),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _getQuestionText(BuildContext context, Phase1Question question) {
    final s = S.of(context);
    switch (question) {
      case Phase1Question.redOrBlack:
        return s.redOrBlackQuestion;
      case Phase1Question.higherOrLower:
        return s.higherOrLowerQuestion;
      case Phase1Question.betweenOrOutside:
        return s.betweenOrOutsideQuestion;
      case Phase1Question.suitSameOrDifferent:
        return s.suitSameOrDifferentQuestion;
    }
  }

  void _handleAnswer(BuildContext context, Phase1Question question, dynamic answer) {
    final cubit = context.read<Phase1Cubit>();
    
    switch (question) {
      case Phase1Question.redOrBlack:
        cubit.answerRedOrBlack(answer as RedBlackAnswer);
        break;
      case Phase1Question.higherOrLower:
        cubit.answerHigherOrLower(answer as HigherLowerAnswer);
        break;
      case Phase1Question.betweenOrOutside:
        cubit.answerBetweenOrOutside(answer as BetweenOutsideAnswer);
        break;
      case Phase1Question.suitSameOrDifferent:
        cubit.answerSuitSameOrDifferent(answer as SuitAnswer);
        break;
    }
  }
}

class _AllPlayersCardsGrid extends StatelessWidget {
  const _AllPlayersCardsGrid({
    required this.playersCards,
    required this.myPlayerId,
  });

  final List<PlayerCards> playersCards;
  final String myPlayerId;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate card dimensions based on available space
        // 2 cards per row with spacing
        final availableWidth = constraints.maxWidth;
        final cardWidth = (availableWidth - 12) / 2; // 12px gap between cards

        return SingleChildScrollView(
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: playersCards.map((playerCards) {
              final isMe = playerCards.playerId == myPlayerId;
              return SizedBox(
                width: cardWidth,
                child: _PlayerCardWidget(
                  playerCards: playerCards,
                  isMe: isMe,
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}

class _PlayerCardWidget extends StatelessWidget {
  const _PlayerCardWidget({
    required this.playerCards,
    required this.isMe,
  });

  final PlayerCards playerCards;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final disabled = !(playerCards.isActive);
    final borderColor = disabled
        ? Colors.grey
        : (isMe ? Theme.of(context).colorScheme.primary : Colors.black);

    // Background tinting: red (wrong), green (correct), grey (left)
    Color backgroundColor;
    if (disabled) {
      backgroundColor = Colors.grey.shade100;
    } else {
      switch (playerCards.lastPickResult) {
        case Phase1PickResult.correct:
          // Stronger, clearly green tint (approx. Green 800 with ~20% alpha)
          backgroundColor = const Color(0xFF2E7D32).withValues(alpha: 0.20);
          break;
        case Phase1PickResult.wrong:
          backgroundColor = const Color(0xFFB00020).withValues(alpha: 0.12);
          break;
        default:
          backgroundColor = Colors.white;
      }
    }

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Player name
        Text(
          disabled ? S.of(context).lostPirate : playerCards.playerName,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: disabled ? Colors.grey : null,
              ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),

        // 4 card placeholders in 2x2 grid
        Opacity(
          opacity: disabled ? 0.5 : 1.0,
          child: _CardPlaceholdersGrid(cards: playerCards.cards),
        ),

        const SizedBox(height: 8),

        // Penalties
        Text(
          'penalties: ${playerCards.penalties}',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: disabled ? Colors.grey : null,
              ),
          textAlign: TextAlign.center,
        ),
      ],
    );

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(
          color: borderColor,
          width: isMe && !disabled ? 2 : 1.5,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(10),
      child: disabled ? Opacity(opacity: 0.7, child: content) : content,
    );
  }
}

class _CardPlaceholdersGrid extends StatelessWidget {
  const _CardPlaceholdersGrid({required this.cards});
  final List<int> cards;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate card size for 4 cards in a row
        final availableWidth = constraints.maxWidth;
        final totalGaps = 3 * 4.0; // 3 gaps of 4px between 4 cards
        final cardWidth = (availableWidth - totalGaps) / 4;
        final cardHeight = cardWidth * 1.4; // Maintain card aspect ratio

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _CardOrPlaceholder(
              cardId: cards.isNotEmpty ? cards[0] : null,
              width: cardWidth,
              height: cardHeight,
            ),
            const SizedBox(width: 4),
            _CardOrPlaceholder(
              cardId: cards.length > 1 ? cards[1] : null,
              width: cardWidth,
              height: cardHeight,
            ),
            const SizedBox(width: 4),
            _CardOrPlaceholder(
              cardId: cards.length > 2 ? cards[2] : null,
              width: cardWidth,
              height: cardHeight,
            ),
            const SizedBox(width: 4),
            _CardOrPlaceholder(
              cardId: cards.length > 3 ? cards[3] : null,
              width: cardWidth,
              height: cardHeight,
            ),
          ],
        );
      },
    );
  }
}

class _CardOrPlaceholder extends StatelessWidget {
  const _CardOrPlaceholder({
    required this.cardId,
    required this.width,
    required this.height,
  });

  final int? cardId;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    if (cardId == null) {
      return _PlaceholderCard(width: width, height: height);
    }

    final card = PlayingCard(id: cardId!);
    return _DynamicCardWidget(card: card, width: width, height: height);
  }
}

class _PlaceholderCard extends StatelessWidget {
  const _PlaceholderCard({required this.width, required this.height});
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          border: Border.all(color: Colors.grey.shade300, width: 1),
          borderRadius: BorderRadius.circular(4),
        ),
        child: CustomPaint(
          painter: _HatchPainter(
            color: Colors.black12,
            spacing: 5,
            strokeWidth: 0.8,
          ),
          size: Size(width, height),
        ),
      ),
    );
  }
}

class _HatchPainter extends CustomPainter {
  _HatchPainter({
    required this.color,
    required this.spacing,
    required this.strokeWidth,
  });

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

    // Calculate font sizes based on card size - smaller for compact layout
    final rankFontSize = (width * 0.3).clamp(7.0, 14.0);
    final suitFontSize = (width * 0.35).clamp(8.0, 16.0);

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black, width: 1),
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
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
              fontSize: rankFontSize,
              fontWeight: FontWeight.bold,
              color: isRed ? Colors.red : Colors.black,
              height: 1.0,
            ),
          ),
          SizedBox(height: height * 0.05),
          Text(
            suitSymbol,
            style: TextStyle(
              fontSize: suitFontSize,
              color: isRed ? Colors.red : Colors.black,
              height: 1.0,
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



class _AnswerButtons extends StatelessWidget {
  const _AnswerButtons({
    required this.question,
    required this.onAnswer,
  });

  final Phase1Question question;
  final Function(dynamic) onAnswer;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    
    switch (question) {
      case Phase1Question.redOrBlack:
        return Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => onAnswer(RedBlackAnswer.red),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: Text(s.red, style: const TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () => onAnswer(RedBlackAnswer.black),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
                child: Text(s.black, style: const TextStyle(color: Colors.white)),
              ),
            ),
          ],
        );
        
      case Phase1Question.higherOrLower:
        return Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => onAnswer(HigherLowerAnswer.higher),
                child: Text(s.higher),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () => onAnswer(HigherLowerAnswer.lower),
                child: Text(s.lower),
              ),
            ),
          ],
        );
        
      case Phase1Question.betweenOrOutside:
        return Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => onAnswer(BetweenOutsideAnswer.between),
                child: Text(s.between),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () => onAnswer(BetweenOutsideAnswer.outside),
                child: Text(s.outside),
              ),
            ),
          ],
        );
        
      case Phase1Question.suitSameOrDifferent:
        return Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => onAnswer(SuitAnswer.same),
                child: Text(s.same),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: () => onAnswer(SuitAnswer.different),
                child: Text(s.different),
              ),
            ),
          ],
        );
    }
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
