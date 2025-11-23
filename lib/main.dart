import 'package:flutter/material.dart';
import 'package:mis_labs_2_api/screens/home_category_screen.dart';
import 'package:mis_labs_2_api/screens/meals_screen.dart';
import 'package:mis_labs_2_api/screens/random_recipe_screen.dart';
import 'package:mis_labs_2_api/screens/recipe_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokemon App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.grey),
      ),
      initialRoute: "/",
      routes: {
        "/": (context) => const HomePage(title: 'Choose a category'),
        "/meals": (context) => const MealsPage(),
        "/recipe": (context) => const RecipeDetailsPage(),
        "/random": (context) => const RandomRecipeDetailsPage(),
      },
    );
  }
}
