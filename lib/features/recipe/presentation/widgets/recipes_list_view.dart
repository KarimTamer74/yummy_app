// features/recipe/presentation/widgets/recipes_list_view.dart
import 'package:flutter/material.dart';
import 'package:yummy_app/features/recipe/data/models/recipe_model.dart';
import 'package:yummy_app/features/recipe/presentation/widgets/recipe_card_widget.dart';

class RecipesListView extends StatelessWidget {
  const RecipesListView({super.key, required this.recipes});
  final List<RecipeModel> recipes ;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          return RecipeCardWidget(recipe: recipes[index]);
        },
      ),
    );
  }
}
