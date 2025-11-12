import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import '../models/game_card.dart';
import '../models/game_difficulty.dart';
import '../models/game_constants.dart';

/// Провайдер управления состоянием игры
class GameProvider with ChangeNotifier {
  // Текущий уровень сложности
  GameDifficulty _currentDifficulty = GameDifficulty.easy;

  // Список карточек на доске
  List<GameCard> _boardCards = [];

  // Количество ходов
  int _movesCount = 0;

  // Оставшееся время в секундах
  int _timeRemaining = 0;

  // Таймер игры
  Timer? _gameTimer;

  // Игра запущена
  bool _gameIsRunning = false;

  // Выбранные карточки (максимум 2)
  final List<GameCard> _selectedCards = [];

  // Совпавшие эмодзи
  final Set<String> _matchedEmojis = {};

  // Игра завершена
  bool _gameCompleted = false;

  // Результат игры (победа или поражение)
  bool _isWinner = false;

  // Геттеры
  GameDifficulty get currentDifficulty => _currentDifficulty;
  List<GameCard> get boardCards => _boardCards;
  int get movesCount => _movesCount;
  int get timeRemaining => _timeRemaining;
  bool get gameIsRunning => _gameIsRunning;
  bool get gameCompleted => _gameCompleted;
  bool get isWinner => _isWinner;
  int get matchedPairs => _matchedEmojis.length;

  /// Форматированное время (MM:SS)
  String get formattedTime {
    final minutes = _timeRemaining ~/ 60;
    final seconds = _timeRemaining % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  /// Конструктор
  GameProvider() {
    _initializeGame();
  }

  /// Инициализация игры
  void _initializeGame() {
    _timeRemaining = _currentDifficulty.minutes * GameConstants.secondsInMinute;
    _makeGameBoard();
  }

  /// Изменить уровень сложности
  void changeDifficulty(GameDifficulty difficulty) {
    if (_currentDifficulty == difficulty) return;

    _currentDifficulty = difficulty;
    _resetGame();
    notifyListeners();
  }

  /// Создать игровую доску
  void _makeGameBoard() {
    _boardCards.clear();
    _matchedEmojis.clear();

    // Получить случайные эмодзи
    final randomEmojis = _getRandomEmojis(_currentDifficulty.numberOfEmojis);

    // Дублировать и перемешать
    final duplicatedEmojis = _duplicateAndRandomizeEmojis(randomEmojis);

    // Создать карточки
    for (int i = 0; i < duplicatedEmojis.length; i++) {
      _boardCards.add(GameCard(
        id: i,
        emoji: duplicatedEmojis[i],
      ));
    }
  }

  /// Получить случайные эмодзи из списка
  List<String> _getRandomEmojis(int count) {
    final random = Random();
    final Set<String> selectedEmojis = {};

    while (selectedEmojis.length < count) {
      final randomIndex = random.nextInt(GameConstants.emojiList.length);
      selectedEmojis.add(GameConstants.emojiList[randomIndex]);
    }

    return selectedEmojis.toList();
  }

  /// Дублировать и перемешать эмодзи
  List<String> _duplicateAndRandomizeEmojis(List<String> emojis) {
    final duplicated = [...emojis, ...emojis];
    final random = Random();

    // Алгоритм Fisher-Yates для перемешивания
    for (int i = duplicated.length - 1; i > 0; i--) {
      final j = random.nextInt(i + 1);
      final temp = duplicated[i];
      duplicated[i] = duplicated[j];
      duplicated[j] = temp;
    }

    return duplicated;
  }

  /// Начать или перезапустить игру
  void startOrResetGame() {
    if (_gameIsRunning) {
      _resetGame();
    } else {
      _startGame();
    }
    notifyListeners();
  }

  /// Начать игру
  void _startGame() {
    _gameIsRunning = true;
    _gameCompleted = false;
    _startTimer();
  }

  /// Сбросить игру
  void _resetGame() {
    _gameIsRunning = false;
    _gameCompleted = false;
    _movesCount = 0;
    _selectedCards.clear();
    _matchedEmojis.clear();
    _timeRemaining = _currentDifficulty.minutes * GameConstants.secondsInMinute;
    _stopTimer();
    _makeGameBoard();
  }

  /// Запустить таймер
  void _startTimer() {
    _stopTimer();
    _gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeRemaining > 0) {
        _timeRemaining--;
        notifyListeners();
      } else {
        _stopTimer();
        _gameIsRunning = false;
        _finishGame(false);
      }
    });
  }

  /// Остановить таймер
  void _stopTimer() {
    _gameTimer?.cancel();
    _gameTimer = null;
  }

  /// Обработка клика по карточке
  void handleCardClick(int cardId) {
    // Проверки: игра запущена, карточка не выбрана, не больше 2 карточек
    if (!_gameIsRunning) return;

    final card = _boardCards.firstWhere((c) => c.id == cardId);

    // Карточка уже совпала или уже выбрана
    if (card.isMatched || card.isFlipped) return;

    // Уже выбрано 2 карточки
    if (_selectedCards.length >= 2) return;

    // Перевернуть карточку
    card.isFlipped = true;
    _selectedCards.add(card);
    notifyListeners();

    // Если выбрано 2 карточки
    if (_selectedCards.length == 2) {
      _movesCount++;
      _checkForMatch();
    }
  }

  /// Проверить совпадение карточек
  void _checkForMatch() {
    final card1 = _selectedCards[0];
    final card2 = _selectedCards[1];

    if (card1.emoji == card2.emoji) {
      // Совпадение!
      card1.isMatched = true;
      card2.isMatched = true;
      _matchedEmojis.add(card1.emoji);
      _selectedCards.clear();
      notifyListeners();

      // Проверить, все ли пары найдены
      if (_matchedEmojis.length == _currentDifficulty.numberOfEmojis) {
        _finishGame(true);
      }
    } else {
      // Не совпало - перевернуть обратно через задержку
      Future.delayed(const Duration(milliseconds: GameConstants.cardFlipDelay), () {
        if (_selectedCards.length == 2) {
          _selectedCards[0].isFlipped = false;
          _selectedCards[1].isFlipped = false;
          _selectedCards.clear();
          notifyListeners();
        }
      });
    }
  }

  /// Завершить игру
  void _finishGame(bool isWinner) {
    _gameIsRunning = false;
    _gameCompleted = true;
    _isWinner = isWinner;
    _stopTimer();
    notifyListeners();
  }

  /// Играть снова
  void playAgain() {
    _resetGame();
    _startGame();
    notifyListeners();
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }
}
