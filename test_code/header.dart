// test_code/header.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/recipe_cubit.dart';

class RecipeViewHeader extends StatefulWidget {
  const RecipeViewHeader({super.key});

  @override
  State<RecipeViewHeader> createState() => _RecipeViewHeaderState();
}

class _RecipeViewHeaderState extends State<RecipeViewHeader> {
  List<String> categories = ['All', 'Breakfast', 'Lunch', 'Dinner', 'Snack'];
  int selected = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        color: Colors.deepOrange,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8.0, 30, 8.0, 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Recipes',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            SearchTextFiled(),
            SizedBox(height: 20),
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return CategoryItem(
                    category: categories[index],
                    isSelected: selected == index,
                    onPressed: () {
                      setState(() {
                        selected = index;
                      });
                      categories[index] == 'All'
                          ? // Fetch all recipes
                            BlocProvider.of<RecipeCubit>(context).getRecipes()
                          :
                            // Fetch recipes by category
                            BlocProvider.of<RecipeCubit>(
                              context,
                            ).getRecipesbyCat(categories[index]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SearchTextFiled extends StatefulWidget {
  const SearchTextFiled({super.key});

  @override
  State<SearchTextFiled> createState() => _SearchTextFiledState();
}

class _SearchTextFiledState extends State<SearchTextFiled> {
  final TextEditingController controller = TextEditingController();
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: 'Search for recipes',
        filled: true,
        fillColor: Colors.white,
        prefixIcon: Icon(Icons.search),
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              controller.clear();
              BlocProvider.of<RecipeCubit>(context).search(controller.text);
            });
          },
          icon: Icon(Icons.close),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
      onChanged: (value) {
        BlocProvider.of<RecipeCubit>(context).search(controller.text);
      },
    );
  }
}

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.category,
    required this.isSelected,
    this.onPressed,
  });
  final String category;
  final void Function()? onPressed;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: isSelected ? Colors.white : Colors.deepOrangeAccent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
            side: BorderSide(color: Colors.white),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          category,
          style: TextStyle(
            fontSize: 18,
            color: isSelected ? Colors.deepOrangeAccent : Colors.white,
          ),
        ),
      ),
    );
  }
}
