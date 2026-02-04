// main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yummy_app/features/recipe/presentation/cubit/recipes_cubit.dart';
import 'package:yummy_app/features/recipe/presentation/screens/recipes_details_screen.dart';
import 'package:yummy_app/features/recipe/presentation/screens/recipes_screen.dart';

void main() {
  runApp(YummlyApp());
}

class YummlyApp extends StatelessWidget {
  const YummlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {'recipes_details_screen': (context) => RecipesDetailsScreen()},
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (context) =>
            RecipesCubit()..filterRecipesByMealType(mealType: 'All'),
        child: RecipesScreen(),
      ),
    );
  }
}
