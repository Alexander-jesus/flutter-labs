import 'package:flutter/material.dart';
import 'game_state.dart';
import 'home_screen.dart';
import 'category_screen.dart';

class ResultScreen extends StatefulWidget {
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
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  int _currentGuessedWords = 0;
  String _currentRank = 'Рядовой';

  @override
  void initState() {
    super.initState();
    // Обновляем статистику только при победе и сохраняем новые значения
    if (widget.isWin) {
      GameState.incrementWins();
      _currentGuessedWords = GameState.guessedWords;
      _currentRank = GameState.currentRank;
    } else {
      _currentGuessedWords = GameState.guessedWords;
      _currentRank = GameState.currentRank;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              widget.isWin ? Icons.emoji_events : Icons.sentiment_very_dissatisfied,
              size: 100,
              color: widget.isWin ? Colors.amber : Colors.red,
            ),
            const SizedBox(height: 24),
            Text(
              widget.isWin ? 'ПОБЕДА!' : 'ПОРАЖЕНИЕ!',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: widget.isWin ? Colors.green : Colors.red,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Загаданное слово:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              widget.word,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Категория: ${widget.category.name}',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            
            // Показываем статистику только при победе
            if (widget.isWin) ...[
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      const Text(
                        'Статистика обновлена! 🎉',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('Угадано слов: $_currentGuessedWords'),
                      Text('Разряд: $_currentRank'),
                    ],
                  ),
                ),
              ),
            ],
            
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const HomeScreen()),
                      (route) => false,
                    );
                  },
                  child: const Text('НА ГЛАВНУЮ'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const CategoryScreen()),
                      (route) => false,
                    );
                  },
                  child: const Text('НОВАЯ ИГРА'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}