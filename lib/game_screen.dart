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
  final int maxMistakes = 6;
  List<String> usedLetters = [];
  late String currentWord;

  @override
  void initState() {
    super.initState();
    // Генерируем случайное слово при создании экрана
    _loadRandomWord();
  }

  // Асинхронный метод для загрузки слова
  Future<void> _loadRandomWord() async {
    try {
      // Используем GameState для получения случайного слова
      final word = await GameState.getRandomWord(widget.category.name);
      setState(() {
        currentWord = word;
      });
    } catch (e) {
      print('Ошибка при загрузке слова: $e');
      // Fallback слово
      setState(() {
        currentWord = 'СЛОВО';
      });
    }
  }

  void onLetterPressed(String letter) {
    if (usedLetters.contains(letter)) return;
    
    setState(() {
      usedLetters.add(letter);
      
      // Проверяем, есть ли буква в слове
      final letterLower = letter.toLowerCase();
      final wordLower = currentWord.toLowerCase();
      
      if (!wordLower.contains(letterLower)) {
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
    for (int i = 0; i < currentWord.length; i++) {
      String char = currentWord[i].toLowerCase();
      if (char == ' ') continue;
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

  // Функция для сброса игры
  Future<void> _resetGame() async {
    try {
      // Загружаем новое слово
      final word = await GameState.getRandomWord(widget.category.name);
      setState(() {
        mistakes = 0;
        usedLetters = [];
        currentWord = word;
      });
    } catch (e) {
      print('Ошибка при сбросе игры: $e');
      setState(() {
        mistakes = 0;
        usedLetters = [];
        currentWord = 'СЛОВО';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.name),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetGame,
            tooltip: 'Новая игра',
          ),
        ],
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
                  'Жизни: ${maxMistakes - mistakes}/$maxMistakes',
                  style: TextStyle(
                    fontSize: 18,
                    color: mistakes > 3 ? Colors.red : Colors.black,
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
              child: HangmanDrawing(mistakes: mistakes, maxMistakes: maxMistakes),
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
      // BottomNavigationBar для навигации
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Главная',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.refresh),
            label: 'Новая игра',
          ),
        ],
        onTap: (index) {
          if (index == 0) {
            Navigator.pop(context);
          } else if (index == 1) {
            _resetGame();
          }
        },
      ),
    );
  }
}