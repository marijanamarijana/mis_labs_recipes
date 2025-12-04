import 'package:flutter/material.dart';
import '../models/recipe_model.dart';
import '../services/notification_service.dart';
import '../widgets/recipe_details.dart';

class RandomRecipeDetailsPage extends StatefulWidget {
  const RandomRecipeDetailsPage({super.key});

  @override
  State<RandomRecipeDetailsPage> createState() => _RandomRecipeDetailsPageState();
}

class _RandomRecipeDetailsPageState extends State<RandomRecipeDetailsPage> {
  late final _recipe = ModalRoute.of(context)!.settings.arguments as Recipe;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            color: Colors.teal.shade200.withAlpha(450),
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(5),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade200,
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
        ),
        centerTitle: true,
        title: Text(
          _recipe.name,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 1,
          ),
        ),
      ),
      body:
      SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: RecipeDetails(recipe: _recipe),
      ),
    );
  }
}
