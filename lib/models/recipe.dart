class Recipe {
  int? id;
  String title;
  String steps;
  String imagePath;

  Recipe({
    this.id,
    required this.title,
    required this.steps,
    required this.imagePath,
  });

  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'steps': steps, 'imagePath': imagePath};
  }

  factory Recipe.fromMap(Map<String, dynamic> map) {
    return Recipe(
      id: map['id'],
      title: map['title'],
      steps: map['steps'],
      imagePath: map['imagePath'],
    );
  }
}
