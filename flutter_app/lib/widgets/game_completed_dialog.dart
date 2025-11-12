import 'package:flutter/material.dart';
import '../models/game_constants.dart';

/// Диалог завершения игры
class GameCompletedDialog extends StatelessWidget {
  final bool isWinner;
  final String timeUsed;
  final int movesCount;
  final VoidCallback onPlayAgain;

  const GameCompletedDialog({
    Key? key,
    required this.isWinner,
    required this.timeUsed,
    required this.movesCount,
    required this.onPlayAgain,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        constraints: const BoxConstraints(maxWidth: 400),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Эмодзи
            Text(
              isWinner ? '🏆' : '😭',
              style: const TextStyle(fontSize: 80),
            ),
            const SizedBox(height: 16),
            // Заголовок
            Text(
              isWinner ? 'Поздравляем!' : 'Не повезло...',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: GameConstants.primaryColor,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            // Сообщение
            Text(
              isWinner ? 'Вы выиграли игру!' : 'Вы проиграли игру!',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            // Статистика
            if (isWinner) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: GameConstants.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Игра завершена за $timeUsed',
                  style: const TextStyle(
                    fontSize: 16,
                    color: GameConstants.primaryColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 12),
            ],
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: GameConstants.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Вы использовали $movesCount ${_getMovesWord(movesCount)}',
                style: const TextStyle(
                  fontSize: 16,
                  color: GameConstants.primaryColor,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),
            // Кнопка "Играть снова"
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  onPlayAgain();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: GameConstants.primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Играть снова',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Получить правильное окончание для слова "ход"
  String _getMovesWord(int count) {
    if (count % 10 == 1 && count % 100 != 11) {
      return 'ход';
    } else if ([2, 3, 4].contains(count % 10) &&
        ![12, 13, 14].contains(count % 100)) {
      return 'хода';
    } else {
      return 'ходов';
    }
  }
}
