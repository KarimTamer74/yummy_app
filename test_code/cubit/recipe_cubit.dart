// test_code/cubit/recipe_cubit.dart
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/data_source.dart';
import '../model.dart';

import 'recipe_state.dart';

class RecipeCubit extends Cubit<RecipeState> {
  RecipeCubit() : super(RecipeInitial());

  DataSource dataSource = DataSource();
  List<Recipe> recipes = [];
  Future<void> getRecipes() async {
    final result = await dataSource.getRecipes();
    result.fold(
      (fail) {
        log("Failure : ${fail.message}");
        emit(RecipeError(fail.message));
      },
      (r) {
        recipes = r;
        emit(RecipeLoaded(r));
      },
    );
  }

  Future<void> getRecipesbyCat(String category) async {
    emit(RecipeLoading());

    final result = await dataSource.getRecipesbyCat(category);
    result.fold(
      (fail) {
        log("Failure : ${fail.message}");
        emit(RecipeError(fail.message));
      },
      (r) {
        recipes = r;
        emit(RecipeLoaded(r));
      },
    );
  }

  search(String qury) {
    List<Recipe> filtered = [];
    for (var element in recipes) {
      if (element.title.toLowerCase().contains(qury.toLowerCase())) {
        filtered.add(element);
      }
    }
    emit(RecipeLoaded(filtered));
  }
}
