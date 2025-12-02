class CategoryModel {
  final int id;
  final String name;
  final String iconCode;

  CategoryModel({
    required this.id,
    required this.name,
    required this.iconCode,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'icon_code': iconCode,
    };
  }

  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'],
      name: map['name'],
      iconCode: map['icon_code'],
    );
  }
}