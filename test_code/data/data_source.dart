// test_code/data/data_source.dart
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'error_handler.dart';
import 'failure.dart';
import '../model.dart';

class DataSource {
  final Dio dio = Dio();
  Future<Either<Failure, List<Recipe>>> getRecipes() async {
    try {
      final Response response = await dio.get('https://dummyjson.com/recipes');
      final List<dynamic> data = response.data['recipes'];
      final List<Recipe> recipes = data
          .map((element) => Recipe.fromJson(element))
          .toList();
      return Right(recipes);
    } on Exception catch (e) {
      return left(ErrorHandler.handle(e).failure);
    }
  }

  Future<Either<Failure, List<Recipe>>> getRecipesbyCat(String category) async {
    try {
      final Response response = await dio.get(
        'https://dummyjson.com/recipes/meal-type/$category',
      );
      final List<dynamic> data = response.data['recipes'];
      final List<Recipe> recipes = data
          .map((element) => Recipe.fromJson(element))
          .toList();
      return Right(recipes);
    } on Exception catch (e) {
      return left(ErrorHandler.handle(e).failure);
    }
  }
}
