import 'package:flutter/material.dart';
import '../models/meal_model.dart';
import '../models/recipe_model.dart';
import '../services/api_service.dart';
import '../widgets/recipe_details.dart';

class RecipeDetailsPage extends StatefulWidget {
  const RecipeDetailsPage({super.key});

  @override
  State<RecipeDetailsPage> createState() => _RecipeDetailsPageState();
}

class _RecipeDetailsPageState extends State<RecipeDetailsPage> {
  late final Meal meal;
  bool _isLoading = true;
  bool _hasLoaded = false;
  late final Recipe _recipe;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    // _recipe = _loadRecipe as Recipe;
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_hasLoaded) {
      meal = ModalRoute.of(context)!.settings.arguments as Meal;
      _loadRecipe();
      _hasLoaded = true;
    }
    }

  @override
  Widget build(BuildContext context) {
    final meal = ModalRoute.of(context)!.settings.arguments as Meal;

    return Scaffold(
      backgroundColor: Colors.red.shade50,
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
                color: Colors.grey.shade300,
                blurRadius: 8,
                offset: Offset(0, 3),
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
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: RecipeDetails(recipe: _recipe),
      ),
    );
  }

  Future<void> _loadRecipe() async {
    final recipe = await _apiService.fetchRecipe(meal.id);
    setState(() {
      _recipe = recipe!;
      _isLoading = false;
    });
  }
}
