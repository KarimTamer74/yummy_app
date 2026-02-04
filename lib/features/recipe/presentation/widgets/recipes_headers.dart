// features/recipe/presentation/widgets/recipes_headers.dart
import 'package:flutter/material.dart';
import 'package:yummy_app/features/recipe/presentation/widgets/meal_type_list_view.dart';
import 'package:yummy_app/features/recipe/presentation/widgets/search_field.dart';

class RecipesHeader extends StatelessWidget {
  const RecipesHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xffFE4723),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 22),
        child: Column(
          spacing: 15,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Recipes",
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            SearchFieldWidget(),

            //* Meal Type List View
            MealTypeListView(),
          ],
        ),
      ),
    );
  }
}
