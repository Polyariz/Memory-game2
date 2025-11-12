/// Модель уровня сложности игры
class GameDifficulty {
  final String name;
  final int rows;
  final int columns;
  final int numberOfEmojis;
  final int minutes;

  const GameDifficulty({
    required this.name,
    required this.rows,
    required this.columns,
    required this.numberOfEmojis,
    required this.minutes,
  });

  /// Легкий уровень: 2x5 сетка, 5 пар эмодзи, 1 минута
  static const easy = GameDifficulty(
    name: 'easy',
    rows: 2,
    columns: 5,
    numberOfEmojis: 5,
    minutes: 1,
  );

  /// Средний уровень: 3x6 сетка, 9 пар эмодзи, 2 минуты
  static const medium = GameDifficulty(
    name: 'medium',
    rows: 3,
    columns: 6,
    numberOfEmojis: 9,
    minutes: 2,
  );

  /// Сложный уровень: 4x8 сетка, 16 пар эмодзи, 3 минуты
  static const hard = GameDifficulty(
    name: 'hard',
    rows: 4,
    columns: 8,
    numberOfEmojis: 16,
    minutes: 3,
  );

  /// Получить уровень по имени
  static GameDifficulty fromName(String name) {
    switch (name) {
      case 'easy':
        return easy;
      case 'medium':
        return medium;
      case 'hard':
        return hard;
      default:
        return easy;
    }
  }

  /// Общее количество карточек на доске
  int get totalCards => rows * columns;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GameDifficulty &&
          runtimeType == other.runtimeType &&
          name == other.name;

  @override
  int get hashCode => name.hashCode;
}
