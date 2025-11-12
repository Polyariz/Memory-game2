import 'package:flutter/material.dart';
import '../models/game_card.dart';
import '../models/game_constants.dart';

/// Виджет игровой карточки
class MemoryCardWidget extends StatelessWidget {
  final GameCard card;
  final VoidCallback onTap;
  final bool isGameRunning;

  const MemoryCardWidget({
    Key? key,
    required this.card,
    required this.onTap,
    required this.isGameRunning,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isGameRunning ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: card.isMatched
              ? GameConstants.cardMatchedColor
              : GameConstants.cardBackgroundColor,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            if (isGameRunning)
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
          ],
        ),
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return ScaleTransition(scale: animation, child: child);
            },
            child: Text(
              card.isFlipped || card.isMatched ? card.emoji : '?',
              key: ValueKey(card.isFlipped || card.isMatched),
              style: TextStyle(
                fontSize: 48,
                color: card.isMatched
                    ? GameConstants.primaryColor
                    : Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
