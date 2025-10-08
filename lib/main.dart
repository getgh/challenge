import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/home_page.dart';
import 'pages/game_page.dart';
import 'pages/win_page.dart';
import 'providers/game_provider.dart';

void main() {
  runApp(const HalloweenStorybook());
}

class HalloweenStorybook extends StatelessWidget {
  const HalloweenStorybook({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GameProvider(),
      child: MaterialApp(
        title: 'Halloween Storybook',
        theme: ThemeData(
          primarySwatch: Colors.orange,
          scaffoldBackgroundColor: Colors.black87,
          textTheme: const TextTheme(
            bodyMedium: TextStyle(color: Colors.white),
          ),
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const HomePage(),
          '/game': (context) => const GamePage(),
          '/win': (context) => const WinPage(),
        },
      ),
    );
  }
}