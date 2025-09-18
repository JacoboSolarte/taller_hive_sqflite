class Ingredient {
  int? id;
  int recipeId;
  String name;

  Ingredient({this.id, required this.recipeId, required this.name});

  Map<String, dynamic> toMap() {
    return {'id': id, 'recipeId': recipeId, 'name': name};
  }

  factory Ingredient.fromMap(Map<String, dynamic> map) {
    return Ingredient(
      id: map['id'],
      recipeId: map['recipeId'],
      name: map['name'],
    );
  }
}
