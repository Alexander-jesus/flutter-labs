import 'package:flutter/material.dart';

class VirtualKeyboard extends StatelessWidget {
  final List<String> usedLetters;
  final Function(String) onLetterPressed;
  final int mistakes;

  VirtualKeyboard({
    super.key,
    required this.usedLetters,
    required this.onLetterPressed,
    required this.mistakes,
  });

  final List<String> firstRow = 'ЁЙЦУКЕ'.split('');     
  final List<String> secondRow = 'НГШЩЗХЪ'.split('');    
  final List<String> thirdRow = 'ФЫВАПРО'.split('');   
  final List<String> fourthRow = 'ЛДЖЭЯЧС'.split('');  
  final List<String> fifthRow = 'МИТЬБЮ'.split('');     

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildKeyboardRow(firstRow),
        const SizedBox(height: 4),
        _buildKeyboardRow(secondRow),
        const SizedBox(height: 4),
        _buildKeyboardRow(thirdRow),
        const SizedBox(height: 4),
        _buildKeyboardRow(fourthRow),
        const SizedBox(height: 4),
        _buildKeyboardRow(fifthRow),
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
          padding: const EdgeInsets.symmetric(horizontal: 0),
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
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
