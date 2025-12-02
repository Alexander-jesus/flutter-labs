import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'game_state.dart';
import 'database_helper.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  
  // Инициализируем базу данных
  final dbHelper = DatabaseHelper();
  await dbHelper.recreateDatabase(); // Создаем БД с данными
  
  // Инициализируем состояние из локального хранилища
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