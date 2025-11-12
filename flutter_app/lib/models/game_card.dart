/// Модель игровой карточки
class GameCard {
  final int id;
  final String emoji;
  bool isFlipped;
  bool isMatched;

  GameCard({
    required this.id,
    required this.emoji,
    this.isFlipped = false,
    this.isMatched = false,
  });

  /// Создать копию карточки с измененными параметрами
  GameCard copyWith({
    int? id,
    String? emoji,
    bool? isFlipped,
    bool? isMatched,
  }) {
    return GameCard(
      id: id ?? this.id,
      emoji: emoji ?? this.emoji,
      isFlipped: isFlipped ?? this.isFlipped,
      isMatched: isMatched ?? this.isMatched,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GameCard && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'GameCard{id: $id, emoji: $emoji, isFlipped: $isFlipped, isMatched: $isMatched}';
  }
}
