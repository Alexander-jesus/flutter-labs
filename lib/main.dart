import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'game_state.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Инициализируем состояние
  await GameState.init();
  
  runApp(const HangmanApp());
}

class HangmanApp extends StatelessWidget {
  const HangmanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Виселица',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}