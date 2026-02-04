// features/recipe/presentation/screens/recipes_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yummy_app/features/recipe/presentation/cubit/recipes_cubit.dart';
import 'package:yummy_app/features/recipe/presentation/cubit/recipes_states.dart';
import 'package:yummy_app/features/recipe/presentation/widgets/recipes_headers.dart';
import 'package:yummy_app/features/recipe/presentation/widgets/recipes_list_view.dart';

class RecipesScreen extends StatelessWidget {
  const RecipesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            //* Recipes Screen Header
            RecipesHeader(),

            //* Recipes List View
            BlocBuilder<RecipesCubit, RecipesState>(
              builder: (context, state) {
                if (state is RecipesLoadingState) {
                  return Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  );
                } else if (state is RecipesFailureState) {
                  return Expanded(
                    child: Center(child: Text(state.errorMessage)),
                  );
                } else if (state is RecipesSuccessState) {
                  return state.recipes.isEmpty
                      ? Expanded(child: Center(child: Text("No recipes Found")))
                      : RecipesListView(recipes: state.recipes);
                }
                return SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
    );
  }
}
