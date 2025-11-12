import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../models/game_constants.dart';
import '../widgets/game_header_widget.dart';
import '../widgets/game_board_widget.dart';
import '../widgets/game_completed_dialog.dart';
import '../widgets/difficulty_selector_widget.dart';

/// Главный экран игры
class GameScreen extends StatefulWidget {
  const GameScreen({Key? key}) : super(key: key);

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  @override
  void initState() {
    super.initState();
    // Слушаем изменения состояния игры
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _listenToGameState();
    });
  }

  void _listenToGameState() {
    final gameProvider = Provider.of<GameProvider>(context, listen: false);
    gameProvider.addListener(_checkGameCompletion);
  }

  void _checkGameCompletion() {
    final gameProvider = Provider.of<GameProvider>(context, listen: false);

    if (gameProvider.gameCompleted) {
      // Убираем слушатель перед показом диалога
      gameProvider.removeListener(_checkGameCompletion);

      // Показываем диалог завершения игры
      Future.microtask(() {
        if (mounted) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (BuildContext context) {
              return GameCompletedDialog(
                isWinner: gameProvider.isWinner,
                timeUsed: gameProvider.formattedTime,
                movesCount: gameProvider.movesCount,
                onPlayAgain: () {
                  gameProvider.playAgain();
                  // Восстанавливаем слушатель
                  _listenToGameState();
                },
              );
            },
          );
        }
      });
    }
  }

  @override
  void dispose() {
    final gameProvider = Provider.of<GameProvider>(context, listen: false);
    gameProvider.removeListener(_checkGameCompletion);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GameConstants.backgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            // Основной контент
            Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Заголовок игры
                    const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text(
                        '🧩 Memory Game',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    // Заголовок с таймером и кнопками
                    const GameHeaderWidget(),
                    // Игровая доска
                    const GameBoardWidget(),
                  ],
                ),
              ),
            ),
            // Кнопка настроек
            const DifficultySelectorWidget(),
          ],
        ),
      ),
    );
  }
}
