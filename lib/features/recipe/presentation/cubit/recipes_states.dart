// features/recipe/presentation/cubit/recipes_states.dart
import 'package:yummy_app/features/recipe/data/models/recipe_model.dart';

abstract class RecipesState {}

class RecipesInitialState extends RecipesState {}

class RecipesLoadingState extends RecipesState {}

class RecipesSuccessState extends RecipesState {
  final List<RecipeModel> recipes;

  RecipesSuccessState({required this.recipes});
}

class RecipesFailureState extends RecipesState {
  final String errorMessage;

  RecipesFailureState({required this.errorMessage});
}
