import 'package:flutter/material.dart';

class GameState {
  static int guessedWords = 0;
  static String currentRank = 'Рядовой';
  static int wins = 0;
  
  static void incrementWins() {
    wins++;
    guessedWords = wins;
    if (wins >= 10) {
      currentRank = 'Сержант';
    } else if (wins >= 5) {
      currentRank = 'Ефрейтор';
    } else {
      currentRank = 'Рядовой';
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
  const Category(name: 'Сериалы', icon: Icons.tv), // Исправлена опечатка "Сермалы" на "Сериалы"
  const Category(name: 'Профессии', icon: Icons.work),
];