import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class GameState {
  static int _guessedWords = 0;
  static String _currentRank = 'Рядовой';
  
  static int get guessedWords => _guessedWords;
  static String get currentRank => _currentRank;
  
  // Инициализация из SharedPreferences
  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _guessedWords = prefs.getInt('guessedWords') ?? 0;
    _updateRank();
  }
  
  static Future<void> incrementWins() async {
    _guessedWords++;
    _updateRank();
    
    // Сохраняем в SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('guessedWords', _guessedWords);
  }
  
  static Future<void> resetStats() async {
    _guessedWords = 0;
    _currentRank = 'Рядовой';
    
    // Сохраняем в SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('guessedWords', _guessedWords);
  }
  
  static void _updateRank() {
    if (_guessedWords >= 200) {
      _currentRank = 'Капитан';      
    } else if (_guessedWords >= 100) {
      _currentRank = 'Лейтенант';  
    } else if (_guessedWords >= 50) {
      _currentRank = 'Прапорщик';      
    } else if (_guessedWords >= 30) {
      _currentRank = 'Старшина';
    } else if (_guessedWords >= 15) {
      _currentRank = 'Сержант';
    } else if (_guessedWords >= 5) {
      _currentRank = 'Ефрейтор';
    } else {
      _currentRank = 'Рядовой';
    }
  }
}

class Category {
  final String name;
  final IconData icon;
  
  const Category({required this.name, required this.icon});
}

final List<Category> categories = [
  const Category(name: 'Без категории', icon: Icons.category),
  const Category(name: 'Животные', icon: Icons.pets),
  const Category(name: 'Города', icon: Icons.location_city),
  const Category(name: 'Страны', icon: Icons.public),
  const Category(name: 'Еда', icon: Icons.restaurant),
  const Category(name: 'Фильмы', icon: Icons.movie),
  const Category(name: 'Сериалы', icon: Icons.tv),
  const Category(name: 'Профессии', icon: Icons.work),
];

final Map<String, List<String>> wordDictionary = {
  'Без категории': ['ПРИМЕР', 'ТЕСТ', 'ПРОГРАММА', 'ФЛАТТЕР', 'ДAРT'],
  'Животные': ['КОШКА', 'СОБАКА', 'ЛЕВ', 'ТИГР', 'СЛОН', 'ЗЕБРА'],
  'Города': ['МОСКВА', 'ПАРИЖ', 'ЛОНДОН', 'ТОКИО', 'БЕРЛИН'],
  'Страны': ['РОССИЯ', 'ФРАНЦИЯ', 'ГЕРМАНИЯ', 'ЯПОНИЯ', 'КАНАДА'],
  'Еда': ['ПИЦЦА', 'СУШИ', 'БУРГЕР', 'САЛАТ', 'СУП'],
  'Фильмы': ['ИЗГОЙ', 'ТИТАНИК', 'ЗНАМЕНИЕ', 'ВРЕМЯ', 'ТЕРМИНАЛ'],
  'Сериалы': ['МОЛОДЕЖКА', 'КУХНЯ', 'ВОРОНИНЫ', 'КАДЕТСТВО', 'СОЛДАТЫ'],
  'Профессии': ['ВРАЧ', 'УЧИТЕЛЬ', 'ПРОГРАММИСТ', 'ИНЖЕНЕР', 'ПОВАР'],
};

String getRandomWord(String category) {
  final words = wordDictionary[category] ?? ['СЛОВО'];
  final random = DateTime.now().millisecondsSinceEpoch % words.length;
  return words[random];
}