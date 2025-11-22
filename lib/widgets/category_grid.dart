import 'package:flutter/material.dart';
import '../models/category_model.dart';
import 'category_card.dart';

class CategoryGrid extends StatefulWidget {
    final List<Category> categories;
    const CategoryGrid({super.key, required this.categories});

@override
State<StatefulWidget> createState() => _CategoryGridState();
}

class _CategoryGridState extends State<CategoryGrid> {
@override
Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: widget.categories.length,
        physics: BouncingScrollPhysics(),
        itemBuilder: (context, index) {
            return Padding(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                child: CategoryCard(category: widget.categories[index]),
            );
        },
);
}
}
