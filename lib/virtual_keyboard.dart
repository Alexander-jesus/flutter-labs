import 'package:flutter/material.dart';

class VirtualKeyboard extends StatelessWidget {
  final List<String> usedLetters;
  final Function(String) onLetterPressed;
  final int mistakes;

  // УБРАТЬ const отсюда
  VirtualKeyboard({
    super.key,
    required this.usedLetters,
    required this.onLetterPressed,
    required this.mistakes,
  });

  // Сделать поля final но НЕ const
  final List<String> firstRow = 'ЙЦУКЕНГШЩЗХЪ'.split('');
  final List<String> secondRow = 'ФЫВАПРОЛДЖЭ'.split('');
  final List<String> thirdRow = 'ЯЧСМИТЬБЮ'.split('');

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildKeyboardRow(firstRow),
        const SizedBox(height: 8),
        _buildKeyboardRow(secondRow),
        const SizedBox(height: 8),
        _buildKeyboardRow(thirdRow),
      ],
    );
  }

  Widget _buildKeyboardRow(List<String> letters) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: letters.map((letter) {
        final isUsed = usedLetters.contains(letter.toLowerCase());
        final isWrong = isUsed && mistakes > 0;
        
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2.0),
          child: KeyboardKey(
            letter: letter,
            isUsed: isUsed,
            isWrong: isWrong,
            onPressed: onLetterPressed,
          ),
        );
      }).toList(),
    );
  }
}

class KeyboardKey extends StatelessWidget {
  final String letter;
  final bool isUsed;
  final bool isWrong;
  final Function(String) onPressed;

  const KeyboardKey({
    super.key,
    required this.letter,
    required this.isUsed,
    required this.isWrong,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isUsed ? null : () => onPressed(letter.toLowerCase()),
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(32, 48),
        padding: const EdgeInsets.all(4),
        backgroundColor: isWrong 
            ? Colors.red.withOpacity(0.3)
            : isUsed 
                ? Colors.grey.withOpacity(0.3)
                : Colors.blue,
        foregroundColor: isWrong ? Colors.white : null,
        disabledBackgroundColor: isWrong 
            ? Colors.red.withOpacity(0.5)
            : Colors.grey.withOpacity(0.5),
      ),
      child: Text(
        letter,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}