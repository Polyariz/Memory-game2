import 'package:flutter/material.dart';

/// Константы игры
class GameConstants {
  /// Список доступных эмодзи для игры
  static const List<String> emojiList = [
    "😀",
    "🥰",
    "🤣",
    "🤡",
    "💩",
    "🤖",
    "🧐",
    "🤔",
    "👀",
    "🗣",
    "🧑🏽",
    "🌚",
    "⛩",
    "🎉",
    "😬",
    "🤑",
    "👽",
    "☂️",
    "🚀",
  ];

  /// Цвета приложения
  static const Color primaryColor = Color(0xFF7158E2);
  static const Color secondaryColor = Color(0xFF2F3542);
  static const Color cardBackgroundColor = Color(0xFF2F3542);
  static const Color cardMatchedColor = Colors.white;
  static const Color backgroundColor = Color(0xFF7158E2);

  /// Задержка перед скрытием несовпавших карточек (в миллисекундах)
  static const int cardFlipDelay = 500;

  /// Секунд в минуте
  static const int secondsInMinute = 60;
}
