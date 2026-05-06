import 'package:flutter/material.dart';

enum GameTheme { stitch, cars, helloKitty, space, fruits }

class ThemeData2 {
  final String name;
  final String emoji;
  final List<String> emojis;
  final Color primaryColor;
  final Color backgroundColor;
  final Color cardColor;
  final Color textColor;
  final String backgroundEmoji;

  const ThemeData2({
    required this.name,
    required this.emoji,
    required this.emojis,
    required this.primaryColor,
    required this.backgroundColor,
    required this.cardColor,
    required this.textColor,
    required this.backgroundEmoji,
  });
}

const Map<GameTheme, ThemeData2> gameThemes = {
  GameTheme.stitch: ThemeData2(
    name: 'Stitch',
    emoji: '💙',
    backgroundEmoji: '🌺',
    emojis: ['👽', '🌺', '🌊', '🏄', '🍍', '🌴', '🐠', '🦀'],
    primaryColor: Color(0xFF1565C0),
    backgroundColor: Color(0xFFE3F2FD),
    cardColor: Color(0xFF42A5F5),
    textColor: Color(0xFF0D47A1),
  ),
  GameTheme.cars: ThemeData2(
    name: 'Arabalar',
    emoji: '🏎️',
    backgroundEmoji: '🏁',
    emojis: ['🏎️', '🚗', '🚕', '🚙', '🚌', '🚎', '🏍️', '🚓'],
    primaryColor: Color(0xFFD32F2F),
    backgroundColor: Color(0xFFFFF3E0),
    cardColor: Color(0xFFFF7043),
    textColor: Color(0xFFBF360C),
  ),
  GameTheme.helloKitty: ThemeData2(
    name: 'Hello Kitty',
    emoji: '🎀',
    backgroundEmoji: '💗',
    emojis: ['🎀', '🌸', '🍭', '⭐', '🦋', '🌈', '🍰', '💖'],
    primaryColor: Color(0xFFE91E8C),
    backgroundColor: Color(0xFFFCE4EC),
    cardColor: Color(0xFFF48FB1),
    textColor: Color(0xFF880E4F),
  ),
  GameTheme.space: ThemeData2(
    name: 'Uzay',
    emoji: '🚀',
    backgroundEmoji: '⭐',
    emojis: ['🚀', '🌙', '⭐', '🪐', '☄️', '👾', '🛸', '🌌'],
    primaryColor: Color(0xFF311B92),
    backgroundColor: Color(0xFF0D0D2B),
    cardColor: Color(0xFF4527A0),
    textColor: Color(0xFFEDE7F6),
  ),
  GameTheme.fruits: ThemeData2(
    name: 'Meyveler',
    emoji: '🍎',
    backgroundEmoji: '🌿',
    emojis: ['🍎', '🍊', '🍋', '🍇', '🍓', '🍑', '🍍', '🥝'],
    primaryColor: Color(0xFF2E7D32),
    backgroundColor: Color(0xFFE8F5E9),
    cardColor: Color(0xFF66BB6A),
    textColor: Color(0xFF1B5E20),
  ),
};
