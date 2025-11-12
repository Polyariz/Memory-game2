import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../models/game_difficulty.dart';
import '../models/game_constants.dart';

/// Виджет выбора сложности игры
class DifficultySelectorWidget extends StatelessWidget {
  const DifficultySelectorWidget({Key? key}) : super(key: key);

  void _showDifficultyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const _DifficultyDialog();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 16,
      right: 16,
      child: IconButton(
        icon: const Icon(
          Icons.settings,
          size: 32,
          color: Colors.white,
        ),
        onPressed: () => _showDifficultyDialog(context),
      ),
    );
  }
}

class _DifficultyDialog extends StatefulWidget {
  const _DifficultyDialog({Key? key}) : super(key: key);

  @override
  State<_DifficultyDialog> createState() => _DifficultyDialogState();
}

class _DifficultyDialogState extends State<_DifficultyDialog> {
  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, gameProvider, child) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: const EdgeInsets.all(24),
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Сложность',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: GameConstants.primaryColor,
                  ),
                ),
                const SizedBox(height: 24),
                // Легкий уровень
                _buildDifficultyOption(
                  context,
                  'Легкий',
                  GameDifficulty.easy,
                  gameProvider.currentDifficulty == GameDifficulty.easy,
                  gameProvider,
                ),
                const SizedBox(height: 12),
                // Средний уровень
                _buildDifficultyOption(
                  context,
                  'Средний',
                  GameDifficulty.medium,
                  gameProvider.currentDifficulty == GameDifficulty.medium,
                  gameProvider,
                ),
                const SizedBox(height: 12),
                // Сложный уровень
                _buildDifficultyOption(
                  context,
                  'Сложный',
                  GameDifficulty.hard,
                  gameProvider.currentDifficulty == GameDifficulty.hard,
                  gameProvider,
                ),
                const SizedBox(height: 24),
                // Кнопка закрыть
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: GameConstants.primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Закрыть',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDifficultyOption(
    BuildContext context,
    String label,
    GameDifficulty difficulty,
    bool isSelected,
    GameProvider gameProvider,
  ) {
    return InkWell(
      onTap: () {
        gameProvider.changeDifficulty(difficulty);
        Navigator.of(context).pop();
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? GameConstants.primaryColor.withOpacity(0.1)
              : Colors.grey.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected
                ? GameConstants.primaryColor
                : Colors.grey.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Radio<GameDifficulty>(
              value: difficulty,
              groupValue: gameProvider.currentDifficulty,
              onChanged: (GameDifficulty? value) {
                if (value != null) {
                  gameProvider.changeDifficulty(value);
                  Navigator.of(context).pop();
                }
              },
              activeColor: GameConstants.primaryColor,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 18,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected
                    ? GameConstants.primaryColor
                    : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
