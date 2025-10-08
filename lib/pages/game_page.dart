import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../widgets/animated_item.dart';

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, gameProvider, child) {
        if (gameProvider.isGameWon) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.pushNamed(context, '/win');
          });
        }

        return Scaffold(
          appBar: AppBar(title: const Text('Find the Hidden Treasure')),
          body: Stack(
            children: gameProvider.items
                .map((item) => AnimatedItem(
                      item: item,
                      onTap: () => gameProvider.handleTap(item),
                    ))
                .toList(),
          ),
        );
      },
    );
  }
}