import 'package:flutter/material.dart';

class HangmanDrawing extends StatelessWidget {
  final int mistakes;
  final int maxMistakes;

  const HangmanDrawing({
    super.key, 
    required this.mistakes,
    this.maxMistakes = 6 // Добавил параметр с значением по умолчанию 6
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(200, 250),
      painter: HangmanPainter(mistakes: mistakes, maxMistakes: maxMistakes),
    );
  }
}

class HangmanPainter extends CustomPainter {
  final int mistakes;
  final int maxMistakes;

  HangmanPainter({required this.mistakes, this.maxMistakes = 6});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.brown
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    // Основа виселицы (всегда отображается)
    // Стойка
    canvas.drawLine(
      Offset(size.width * 0.2, size.height * 0.9),
      Offset(size.width * 0.2, size.height * 0.1),
      paint,
    );
    
    // Верхняя перекладина
    canvas.drawLine(
      Offset(size.width * 0.2, size.height * 0.1),
      Offset(size.width * 0.6, size.height * 0.1),
      paint,
    );
    
    // Верёвка
    canvas.drawLine(
      Offset(size.width * 0.6, size.height * 0.1),
      Offset(size.width * 0.6, size.height * 0.2),
      paint,
    );

    // Постепенное рисование человечка в зависимости от ошибок
    // Теперь каждая ошибка = 1 часть из 6
    if (mistakes >= 1) {
      // Голова
      canvas.drawCircle(
        Offset(size.width * 0.6, size.height * 0.25),
        size.height * 0.05,
        paint,
      );
    }

    if (mistakes >= 2) {
      // Тело
      canvas.drawLine(
        Offset(size.width * 0.6, size.height * 0.3),
        Offset(size.width * 0.6, size.height * 0.5),
        paint,
      );
    }

    if (mistakes >= 3) {
      // Левая рука
      canvas.drawLine(
        Offset(size.width * 0.6, size.height * 0.35),
        Offset(size.width * 0.5, size.height * 0.4),
        paint,
      );
    }

    if (mistakes >= 4) {
      // Правая рука
      canvas.drawLine(
        Offset(size.width * 0.6, size.height * 0.35),
        Offset(size.width * 0.7, size.height * 0.4),
        paint,
      );
    }

    if (mistakes >= 5) {
      // Левая нога
      canvas.drawLine(
        Offset(size.width * 0.6, size.height * 0.5),
        Offset(size.width * 0.5, size.height * 0.6),
        paint,
      );
    }

    if (mistakes >= 6) {
      // Правая нога
      canvas.drawLine(
        Offset(size.width * 0.6, size.height * 0.5),
        Offset(size.width * 0.7, size.height * 0.6),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}