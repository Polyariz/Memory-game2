import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../models/game_constants.dart';
import 'memory_card_widget.dart';

/// Виджет игровой доски
class GameBoardWidget extends StatelessWidget {
  const GameBoardWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, gameProvider, child) {
        final difficulty = gameProvider.currentDifficulty;
        final cards = gameProvider.boardCards;

        return Container(
          padding: const EdgeInsets.all(16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: difficulty.columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.0,
            ),
            itemCount: cards.length,
            itemBuilder: (context, index) {
              final card = cards[index];
              return MemoryCardWidget(
                card: card,
                isGameRunning: gameProvider.gameIsRunning,
                onTap: () => gameProvider.handleCardClick(card.id),
              );
            },
          ),
        );
      },
    );
  }
}
