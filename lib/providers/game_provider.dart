import 'dart:async';
import 'package:flutter/material.dart';
import '../models/memory_card.dart';
import '../models/game_theme.dart';

class GameProvider extends ChangeNotifier {
  GameTheme _currentTheme = GameTheme.stitch;
  List<MemoryCard> _cards = [];
  int? _firstFlippedIndex;
  bool _isChecking = false;
  int _moves = 0;
  int _matches = 0;
  int _seconds = 0;
  Timer? _timer;
  bool _gameWon = false;

  GameTheme get currentTheme => _currentTheme;
  List<MemoryCard> get cards => _cards;
  int get moves => _moves;
  int get matches => _matches;
  int get seconds => _seconds;
  bool get gameWon => _gameWon;
  ThemeData2 get themeData => gameThemes[_currentTheme]!;

  void setTheme(GameTheme theme) {
    _currentTheme = theme;
    startGame();
  }

  void startGame() {
    _timer?.cancel();
    _cards = [];
    _firstFlippedIndex = null;
    _isChecking = false;
    _moves = 0;
    _matches = 0;
    _seconds = 0;
    _gameWon = false;

    final emojis = List<String>.from(gameThemes[_currentTheme]!.emojis);
    final pairs = [...emojis, ...emojis];
    pairs.shuffle();

    _cards = List.generate(
      pairs.length,
      (i) => MemoryCard(id: i, emoji: pairs[i]),
    );

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      _seconds++;
      notifyListeners();
    });

    notifyListeners();
  }

  void flipCard(int index) {
    if (_isChecking) return;
    if (_cards[index].isFlipped) return;
    if (_cards[index].isMatched) return;

    _cards[index].isFlipped = true;
    notifyListeners();

    if (_firstFlippedIndex == null) {
      _firstFlippedIndex = index;
    } else {
      _moves++;
      _isChecking = true;

      final first = _firstFlippedIndex!;
      _firstFlippedIndex = null;

      if (_cards[first].emoji == _cards[index].emoji) {
        _cards[first].isMatched = true;
        _cards[index].isMatched = true;
        _matches++;
        _isChecking = false;

        if (_matches == _cards.length ~/ 2) {
          _gameWon = true;
          _timer?.cancel();
        }
        notifyListeners();
      } else {
        Future.delayed(const Duration(milliseconds: 900), () {
          _cards[first].isFlipped = false;
          _cards[index].isFlipped = false;
          _isChecking = false;
          notifyListeners();
        });
      }
    }
  }

  String get formattedTime {
    final m = _seconds ~/ 60;
    final s = _seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
