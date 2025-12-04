import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../models/meal_model.dart';
import '../services/api_service.dart';
import '../widgets/meal_grid.dart';

class MealsPage extends StatefulWidget{
  const MealsPage({super.key});

  @override
  State<MealsPage> createState() => _MealsPageState();
}

class _MealsPageState extends State<MealsPage> {

  late Category category;
  List<Meal> _meals = [];
  List<Meal> _filteredMeals = [];
  String _searchQuery = '';
  bool _isLoading = true;
  bool _hasLoaded = false;
  final ApiService _apiService = ApiService();
  final TextEditingController _searchController = TextEditingController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_hasLoaded) {
      category = ModalRoute.of(context)!.settings.arguments as Category;
      _loadMealsList();
      _hasLoaded = true;
    }
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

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
                color: Colors.grey.shade300,
                blurRadius: 8,
                offset: Offset(0, 3),
              ),
            ],
          ),
        ),
        centerTitle: true,
        title: Text(
          "${category.name} meals",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 1,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.shuffle, color: Colors.white),
            onPressed: () async {
              final recipe = await _apiService.getRandomRecipe();
              if (recipe != null) {
                Navigator.pushNamed(
                  context,
                  '/random',
                  arguments: recipe,
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Failed to fetch a random recipe.")),
                );
              }
            },
          ),
          IconButton(
            icon: Icon(Icons.favorite, color: Colors.redAccent),
            onPressed: () {
              Navigator.pushNamed(context, '/favorites');
            },
          ),
        ],
      ),
      body:
      Column(
        children: [
          Padding(
            padding: EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              style: TextStyle(
                color: Colors.teal.shade700,
                fontWeight: FontWeight.bold,
              ),
              decoration: InputDecoration(
                hintText: 'Search meals...',
                hintStyle: TextStyle(
                  color: Colors.teal.shade700,
                ),
                prefixIcon: Icon(Icons.search,
                    color: Colors.teal.shade700),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                      color: Colors.teal.shade700,
                      width: 2
                  )
                ),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                        color: Colors.teal.shade700,
                        width: 2
                    ),
                ),
              ),
              onChanged: _onSearchChanged,
              onSubmitted: _onSearchChanged,
            ),
          ),
          Expanded(
            child: _filteredMeals.isEmpty && _searchQuery.isNotEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off,
                      size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No meals found',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            )
                : Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: MealGrid(meals:_filteredMeals),
            ),
          ),
        ],
      ),
    );
  }


  void _loadMealsList() async {
    final mealsList = await _apiService.loadMealsList(category.name);
    setState(() {
      _meals = mealsList;
      _filteredMeals = mealsList;
      _isLoading = false;
    });
  }

  void _onSearchChanged(String query) async {
    setState(() {
      _searchQuery = query;
      _isLoading = true;
    });

    if (query.isEmpty) {
      setState(() {
        _filteredMeals = _meals;
        _isLoading = false;
      });
    } else {
      final results = await _apiService.searchMeals(query);
      setState(() {
        _filteredMeals = results;
        _isLoading = false;
      });
    }
  }

}
