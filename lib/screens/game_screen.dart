import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../widgets/memory_card_widget.dart';
import '../widgets/win_dialog.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, game, _) {
        final theme = game.themeData;
        final isSpace = theme.backgroundColor.computeLuminance() < 0.2;

        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (game.gameWon) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => WinDialog(
                moves: game.moves,
                time: game.formattedTime,
                onReplay: () {
                  Navigator.pop(context);
                  game.startGame();
                },
                onHome: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                themeData: theme,
              ),
            );
          }
        });

        return Scaffold(
          backgroundColor: theme.backgroundColor,
          appBar: AppBar(
            backgroundColor: theme.primaryColor,
            foregroundColor: Colors.white,
            title: Text(
              theme.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () => game.startGame(),
              ),
            ],
          ),
          body: Column(
            children: [
              // Stats bar
              Container(
                color: theme.primaryColor.withOpacity(0.15),
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _StatItem(
                      icon: '🎯',
                      label: 'Hamle',
                      value: '${game.moves}',
                      textColor: isSpace ? Colors.white : theme.textColor,
                    ),
                    _StatItem(
                      icon: '⏱️',
                      label: 'Süre',
                      value: game.formattedTime,
                      textColor: isSpace ? Colors.white : theme.textColor,
                    ),
                    _StatItem(
                      icon: '✅',
                      label: 'Eşleşme',
                      value: '${game.matches}/${game.cards.length ~/ 2}',
                      textColor: isSpace ? Colors.white : theme.textColor,
                    ),
                  ],
                ),
              ),
              // Card grid
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                    ),
                    itemCount: game.cards.length,
                    itemBuilder: (context, index) {
                      return MemoryCardWidget(
                        card: game.cards[index],
                        cardColor: theme.cardColor,
                        onTap: () => game.flipCard(index),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatItem extends StatelessWidget {
  final String icon;
  final String label;
  final String value;
  final Color textColor;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(icon, style: const TextStyle(fontSize: 20)),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: textColor.withOpacity(0.7)),
        ),
      ],
    );
  }
}
