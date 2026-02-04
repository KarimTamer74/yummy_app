// features/recipe/presentation/cubit/recipes_cubit.dart
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yummy_app/features/recipe/data/data_source/remote_data_source.dart';
import 'package:yummy_app/features/recipe/data/models/recipe_model.dart';
import 'package:yummy_app/features/recipe/presentation/cubit/recipes_states.dart';

class RecipesCubit extends Cubit<RecipesState> {
  RecipesCubit() : super(RecipesInitialState());
  RemoteDataSource remoteDataSource = RemoteDataSource();

  List<RecipeModel> result = [];
  Future<void> filterRecipesByMealType({required String mealType}) async {
    log("Meal Type: $mealType");
    emit(RecipesLoadingState());
    try {
      final result = await remoteDataSource.filterRecipesByMealType(
        mealType: mealType,
      );
      result.fold(
        (l) {
          emit(RecipesFailureState(errorMessage: l.message));
        },
        (r) {
          emit(RecipesSuccessState(recipes: r));
        },
      );
    } catch (e) {
      log("Error in cubit: $e");
    }
  }

  searchRecipes(String searched) {
    List<RecipeModel> filterdRecipes = [];
    for (var element in result) {
      if (element.name.toLowerCase().contains(searched.toLowerCase())) {
        filterdRecipes.add(element);
      }
    }
    emit(RecipesSuccessState(recipes: filterdRecipes));
  }
}
