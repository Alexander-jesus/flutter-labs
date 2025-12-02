import 'package:flutter/material.dart';
import 'storage_service.dart';
import 'database_helper.dart'; 

class GameState {
  static int _guessedWords = 0;
  static String _currentRank = 'Рядовой';
  static final StorageService _storage = StorageService();
  static final DatabaseHelper _dbHelper = DatabaseHelper(); // Создаем экземпляр
  
  static int get guessedWords => _guessedWords;
  static String get currentRank => _currentRank;
  
  // Инициализация из локального хранилища
  static Future<void> init() async {
    final stats = await _storage.loadGameStats();
    _guessedWords = stats['guessedWords'];
    _currentRank = stats['currentRank'];
    _updateRank();
  }
  
  static Future<void> incrementWins() async {
    _guessedWords++;
    _updateRank();
    await _storage.saveGameStats(_guessedWords, _currentRank);
  }
  
  static Future<void> resetStats() async {
    _guessedWords = 0;
    _currentRank = 'Рядовой';
    await _storage.resetStats();
  }
  
  static void _updateRank() {
    if (_guessedWords >= 2500) {
      _currentRank = 'Генералиссимус';   
    } else if (_guessedWords >= 1500) {
      _currentRank = 'Маршал';  
    } else if (_guessedWords >= 1000) {
      _currentRank = 'Генерал';  
    } else if (_guessedWords >= 675) {
      _currentRank = 'Полковник';     
    } else if (_guessedWords >= 450) {
      _currentRank = 'Подполковник';   
    } else if (_guessedWords >= 300) {
      _currentRank = 'Майор';   
    } else if (_guessedWords >= 180) {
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

  static Future<String> getRandomWord(String category) async {
    print('=== ПОЛУЧЕНИЕ СЛОВА ИЗ БД ДЛЯ КАТЕГОРИИ: $category ===');
    
    try {
      // 1. Получаем ID категории из БД
      final categoryId = await _dbHelper.getCategoryIdByName(category);
      print('ID категории из БД: $categoryId');
      
      // 2. Получаем случайное слово из БД
      final word = await _dbHelper.getRandomWordByCategory(categoryId);
      print('СЛОВО ИЗ БД: $word');
      print('=========================================');
      
      return word;
    } catch (e) {
      print('ОШИБКА БД: $e');
      print('Используем fallback');
      print('=========================================');
      // Только в случае ошибки используем fallback
      return _getFallbackWord(category);
    }
  }

  // Fallback словарь на случай ошибок БД (только 1 слово на категорию)
  static String _getFallbackWord(String category) {
    final Map<String, String> fallbackWords = {
      'Без категории': 'ПРИМЕР',
      'Животные': 'КОШКА',
      'Города': 'МОСКВА',
      'Страны': 'РОССИЯ',
      'Еда': 'ПИЦЦА',
      'Фильмы': 'ИЗГОЙ',
      'Сериалы': 'МОЛОДЕЖКА',
      'Профессии': 'ВРАЧ',
    };
    
    return fallbackWords[category] ?? 'СЛОВО';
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
