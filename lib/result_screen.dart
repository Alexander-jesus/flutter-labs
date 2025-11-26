import 'package:flutter/material.dart';
import 'game_state.dart';
import 'home_screen.dart';

class ResultScreen extends StatelessWidget {
  final bool isWin;
  final String word;
  final Category category;

  const ResultScreen({
    super.key,
    required this.isWin,
    required this.word,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    if (isWin) {
      GameState.incrementWins();
    }

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isWin ? Icons.emoji_events : Icons.sentiment_very_dissatisfied,
              size: 100,
              color: isWin ? Colors.amber : Colors.red,
            ),
            const SizedBox(height: 24),
            Text(
              isWin ? 'ПОБЕДА!' : 'ПОРАЖЕНИЕ!',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: isWin ? Colors.green : Colors.red,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Загаданное слово:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              word,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Категория: ${category.name}',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
              child: const Text(
                'НА ГЛАВНЫЙ ЭКРАН',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}