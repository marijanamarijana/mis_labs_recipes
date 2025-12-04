import 'package:flutter/material.dart';
import '../services/favorites_service.dart';
import '../widgets/meal_grid.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final favoritesService = FavoritesService();

  @override
  Widget build(BuildContext context) {
    final favorites = favoritesService.favorites;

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
              color: Colors.grey.shade300,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
      ),
      centerTitle: true,
      title: Text(
        "Favorite Recipes",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w900,
          color: Colors.white,
          letterSpacing: 1,
        ),
      ),
      ),
      body: favorites.isEmpty
          ? Center(
        child: Text(
          'No favorite meals yet!',
          style: TextStyle(fontSize: 18),
        ),
      )
          : Padding(
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: MealGrid(meals: favorites),
      ),
    );
  }
}
