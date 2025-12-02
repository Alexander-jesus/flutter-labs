import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  static const String _guessedWordsKey = 'guessed_words';
  static const String _currentRankKey = 'current_rank';

  Future<void> saveGameStats(int guessedWords, String currentRank) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_guessedWordsKey, guessedWords);
    await prefs.setString(_currentRankKey, currentRank);
  }

  Future<Map<String, dynamic>> loadGameStats() async {
    final prefs = await SharedPreferences.getInstance();
    final guessedWords = prefs.getInt(_guessedWordsKey) ?? 0;
    final currentRank = prefs.getString(_currentRankKey) ?? 'Рядовой';
    
    return {
      'guessedWords': guessedWords,
      'currentRank': currentRank,
    };
  }

  Future<void> resetStats() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_guessedWordsKey);
    await prefs.remove(_currentRankKey);
  }
}
