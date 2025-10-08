import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halloween Storybook')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to the Spooky Storybook!'
              '\nInstructions:\n'
                  '- Embark on a creepy adventure to find the hidden treasure!\n '
                  '- Tap the spooky objects (ghosts, pumpkins, bats) floating around the screen.\n '
                  '- Beware of some are traps that trigger a chilling jump scare!\n '
                  '- Find the correct item to win and hear a festive victory tune.\n '
                  '- Can you survive the haunted challenge?',
              style: TextStyle(fontSize: 24, color: Colors.orange),
              
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/game'),
              child: const Text('Start the Adventure'),
            ),
          ],
        ),
      ),
    );
  }
}