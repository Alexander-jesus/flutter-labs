class WordModel {
  final int id;
  final String text;
  final int categoryId;

  WordModel({
    required this.id,
    required this.text,
    required this.categoryId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
      'category_id': categoryId,
    };
  }

  factory WordModel.fromMap(Map<String, dynamic> map) {
    return WordModel(
      id: map['id'],
      text: map['text'],
      categoryId: map['category_id'],
    );
  }
}