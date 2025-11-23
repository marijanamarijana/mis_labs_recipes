class Recipe{
  String id;
  String name;
  String img;

  String instructions;
  String youtube;
  Map<String, String> ingredients;

  Recipe({
    required this.id,
    required this.name,
    required this.img,
    required this.instructions,
    required this.youtube,
    required this.ingredients
  });

  Recipe.fromJson(Map<String, dynamic> data):
        id = data['idMeal'],
        name = data['strMeal'],
        img = data['strMealThumb'],
        instructions = data['strInstructions'],
        youtube = data['strYoutube'] ?? "",
        ingredients = _extractIngredients(data);


  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'img': img,
    "instructions" : instructions,
    "youtube" : youtube,
    "ingredients" : ingredients
  };

  static Map<String, String> _extractIngredients(Map<String, dynamic> data) {
    final Map<String, String>  result = {};

    for (int i = 1; i <= 20; i++) {
      String ingredient = data['strIngredient$i'];
      String measure = data['strMeasure$i'];

      if (ingredient != "" &&
          ingredient.toString().trim().isNotEmpty &&
          ingredient.toString() != "null") {
        result[ingredient.toString()] = measure;
      }
    }

    return result;
  }

}