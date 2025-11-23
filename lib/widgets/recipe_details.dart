import 'package:flutter/material.dart';
import '../models/recipe_model.dart';

class RecipeDetails extends StatelessWidget {
  final Recipe recipe;
  const RecipeDetails({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.teal.shade300,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(
              recipe.img,
              height: 240,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),

        SizedBox(height: 20),
        Text(
          recipe.name,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w900,
            color: Colors.white,
            letterSpacing: 1,
            shadows: [
              Shadow(offset: Offset(-1.5, -1.5), blurRadius: 2, color: Colors.teal.shade700),
              Shadow(offset: Offset(1.5, -1.5), blurRadius: 2, color: Colors.teal.shade700),
              Shadow(offset: Offset(1.5, 1.5), blurRadius: 2, color: Colors.teal.shade700),
              Shadow(offset: Offset(-1.5, 1.5), blurRadius: 2, color: Colors.teal.shade700),
            ],
          ),
        ),
        SizedBox(height: 20),

        Padding(padding: EdgeInsets.symmetric(horizontal: 12),
        child:
        Text(
          "Ingredients",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Colors.teal.shade700,
            letterSpacing: 2
          ),
        ),
        ),
        SizedBox(height: 8),

        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.teal.withAlpha(600),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.teal.shade600.withAlpha(850), width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: recipe.ingredients.entries.map((entry) {
              return Column(
                children: [
                  Row(
                  children: [
                    Icon(Icons.adjust, color: Colors.teal, size: 20),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "${entry.value} ${entry.key}",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.teal.shade800,
                          wordSpacing: 1,
                          fontWeight: FontWeight.w600
                        ))),
                  ],
                ),
                  Divider(
                      color: Colors.teal.withAlpha(850),
                      thickness: 1
                  ),
              ]
              );
            }).toList(),

          ),
        ),

        SizedBox(height: 25),

        Padding(padding: EdgeInsets.symmetric(horizontal: 12),
          child:
          Text(
            "Instructions",
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colors.teal.shade700,
                letterSpacing: 2
            ),
          ),
        ),
         SizedBox(height: 8),

        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.teal.shade200.withAlpha(500),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.teal.shade300,
                blurRadius: 6,
                offset: Offset(0, 2),
              )
            ],
          ),
          child: Padding(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Text(
            recipe.instructions,
            style: TextStyle(
              fontSize: 16,
              color: Colors.black87
            ),
          ),
          )
        ),

        SizedBox(height: 25),

        if (recipe.youtube.isNotEmpty)
          Column(
            children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.teal.shade400,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.teal.shade300,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.video_library, color: Colors.white),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "Watch on YouTube",
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.teal.shade200.withAlpha(120),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        recipe.youtube,
                        maxLines: 5,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],),),
          ]),

        SizedBox(height: 30),
      ],
    );
  }
}
