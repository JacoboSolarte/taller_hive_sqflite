import 'package:flutter/material.dart';
import '../db/db_helper.dart';
import '../models/recipe.dart';

class AddRecipeScreen extends StatefulWidget {
  @override
  _AddRecipeScreenState createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final titleCtrl = TextEditingController();
  final stepsCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Agregar Receta")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleCtrl,
              decoration: InputDecoration(labelText: "Título"),
            ),
            TextField(
              controller: stepsCtrl,
              decoration: InputDecoration(labelText: "Pasos"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Guardar"),
              onPressed: () async {
                final recipe = Recipe(
                  title: titleCtrl.text,
                  steps: stepsCtrl.text,
                  imagePath: "",
                );
                await DBHelper.insertRecipe(recipe);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
