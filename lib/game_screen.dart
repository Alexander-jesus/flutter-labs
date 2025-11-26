import 'package:flutter/material.dart';
import 'game_state.dart';
import 'hangman_drawing.dart';
import 'virtual_keyboard.dart';
import 'result_screen.dart';

class GameScreen extends StatefulWidget {
  final Category category;

  const GameScreen({super.key, required this.category});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  int mistakes = 0;
  final int maxMistakes = 6; // Изменил с 9 на 6
  List<String> usedLetters = [];
  String currentWord = 'ПРИМЕР'; // Заглушка для демонстрации

  void onLetterPressed(String letter) {
    if (usedLetters.contains(letter)) return;
    
    setState(() {
      usedLetters.add(letter);
      
      // Проверяем, есть ли буква в слове
      if (!currentWord.toLowerCase().contains(letter.toLowerCase())) {
        mistakes++;
      }
      
      // Проверка конца игры
      final bool isWin = _isWordGuessed();
      final bool isLose = mistakes >= maxMistakes;
      
      if (isWin || isLose) {
        Future.delayed(const Duration(milliseconds: 500), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => ResultScreen(
                isWin: isWin,
                word: currentWord,
                category: widget.category,
              ),
            ),
          );
        });
      }
    });
  }

  bool _isWordGuessed() {
    // Слово угадано, если все буквы есть в usedLetters
    for (int i = 0; i < currentWord.length; i++) {
      String char = currentWord[i].toLowerCase();
      if (char == ' ') continue; // Пропускаем пробелы
      if (!usedLetters.contains(char)) {
        return false;
      }
    }
    return true;
  }

  String getDisplayWord() {
    return currentWord.split('').map((char) {
      if (char == ' ') return '  ';
      return usedLetters.contains(char.toLowerCase()) ? char : '_';
    }).join(' ');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.name),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Счетчик жизней
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Жизни: ${maxMistakes - mistakes}/$maxMistakes', // Теперь показывает 6/6
                  style: TextStyle(
                    fontSize: 18,
                    color: mistakes > 3 ? Colors.red : Colors.black, // Изменил порог для красного цвета
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Chip(
                  label: Text(widget.category.name),
                  backgroundColor: Colors.blue[50],
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            // Рисунок виселицы
            Expanded(
              flex: 2,
              child: HangmanDrawing(mistakes: mistakes, maxMistakes: maxMistakes), // Добавил maxMistakes
            ),
            
            const SizedBox(height: 20),
            
            // Отображение слова
            Text(
              getDisplayWord(),
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Виртуальная клавиатура
            Expanded(
              flex: 3,
              child: VirtualKeyboard(
                usedLetters: usedLetters,
                onLetterPressed: onLetterPressed,
                mistakes: mistakes,
              ),
            ),
          ],
        ),
      ),
    );
  }
}