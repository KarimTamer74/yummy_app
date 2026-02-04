// features/recipe/data/data_source/remote_data_source.dart
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:yummy_app/core/errors/error_handler.dart';
import 'package:yummy_app/core/errors/failure.dart';
import 'package:yummy_app/features/recipe/data/models/recipe_model.dart';

class RemoteDataSource {
  final Dio dio = Dio();

  Future<Either<Failure,List<RecipeModel>>> filterRecipesByMealType({
    required String mealType,
  }) async {
    try {
      List<RecipeModel> recipes = [];
  Response response=    mealType == 'All'
          ? await dio.get('https://dummyjson.com/recipes')
          : await dio.get('https://dummyjson.com/recipes/meal-type/$mealType');

      final List<dynamic> data = response.data['recipes'];
      for (var element in data) {
        RecipeModel model = RecipeModel.fromJson(element);
        recipes.add(model);
      }
      log(data.toString());
      return Right(recipes);
    } on Exception catch (e) {
      log("Error: $e");
    return Left(ErrorHandler.handle(e).failure);
    }
  }
}
