// test_code/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/recipe_cubit.dart';
import 'header.dart';
import 'recipes_list.dart';

void main() {
  runApp(YummyApp());
}

class YummyApp extends StatelessWidget {
  const YummyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (context) => RecipeCubit()..getRecipes(),
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                RecipeViewHeader(),
                //* Recipe list will go here
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12.0, 8.0, 12.0, 0),
                    child: RecipeListView(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
