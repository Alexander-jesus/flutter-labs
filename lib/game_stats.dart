class GameStats {
  int id;
  int guessedWords;
  String currentRank;
  DateTime lastUpdated;

  GameStats({
    this.id = 0,
    required this.guessedWords,
    required this.currentRank,
    required this.lastUpdated,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'guessedWords': guessedWords,
      'currentRank': currentRank,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }

  factory GameStats.fromMap(Map<String, dynamic> map) {
    return GameStats(
      id: map['id'],
      guessedWords: map['guessedWords'],
      currentRank: map['currentRank'],
      lastUpdated: DateTime.parse(map['lastUpdated']),
    );
  }
}