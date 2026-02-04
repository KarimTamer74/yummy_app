// features/recipe/presentation/widgets/meal_type_list_view.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yummy_app/features/recipe/presentation/cubit/recipes_cubit.dart';

class MealTypeListView extends StatefulWidget {
  const MealTypeListView({super.key});

  @override
  State<MealTypeListView> createState() => _MealTypeListViewState();
}

class _MealTypeListViewState extends State<MealTypeListView> {
  final List<String> mealTypes = [
    'All',
    'Snack',
    'Breakfast',
    'Lunch',
    'Dinner',
  ];
  int slectedType = 0;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: ListView.builder(
        itemCount: mealTypes.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: InkWell(
              onTap: () {
                setState(() {
                  slectedType = index;
                });
                BlocProvider.of<RecipesCubit>(
                        context,
                      ).filterRecipesByMealType(mealType: mealTypes[index]);
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: index == slectedType
                      ? Colors.white
                      : Color(0xffFF6812),
                  shape: BoxShape.rectangle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text(
                    mealTypes[index],
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: index != slectedType
                          ? Colors.white
                          : Color(0xffF8824F),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
