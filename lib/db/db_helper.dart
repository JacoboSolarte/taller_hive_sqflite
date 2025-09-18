import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/recipe.dart';
import '../models/ingredient.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDb();
    return _db!;
  }

  static Future<Database> initDb() async {
    final path = join(await getDatabasesPath(), 'recipes.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE recipes(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            steps TEXT,
            imagePath TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE ingredients(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            recipeId INTEGER,
            name TEXT,
            FOREIGN KEY(recipeId) REFERENCES recipes(id) ON DELETE CASCADE
          )
        ''');
      },
    );
  }

  // CRUD Recetas
  static Future<int> insertRecipe(Recipe recipe) async {
    final db = await database;
    return await db.insert('recipes', recipe.toMap());
  }

  static Future<List<Recipe>> getRecipes() async {
    final db = await database;
    final res = await db.query('recipes');
    return res.map((e) => Recipe.fromMap(e)).toList();
  }

  static Future<int> updateRecipe(Recipe recipe) async {
    final db = await database;
    return await db.update(
      'recipes',
      recipe.toMap(),
      where: 'id = ?',
      whereArgs: [recipe.id],
    );
  }

  static Future<int> deleteRecipe(int id) async {
    final db = await database;
    return await db.delete('recipes', where: 'id = ?', whereArgs: [id]);
  }

  // Ingredientes
  static Future<int> insertIngredient(Ingredient ing) async {
    final db = await database;
    return await db.insert('ingredients', ing.toMap());
  }

  static Future<List<Ingredient>> getIngredients(int recipeId) async {
    final db = await database;
    final res = await db.query(
      'ingredients',
      where: 'recipeId = ?',
      whereArgs: [recipeId],
    );
    return res.map((e) => Ingredient.fromMap(e)).toList();
  }
}
