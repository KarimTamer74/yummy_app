// features/recipe/presentation/widgets/search_field.dart
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yummy_app/features/recipe/presentation/cubit/recipes_cubit.dart';

class SearchFieldWidget extends StatefulWidget {
  const SearchFieldWidget({super.key});

  @override
  State<SearchFieldWidget> createState() => _SearchFieldWidgetState();
}

class _SearchFieldWidgetState extends State<SearchFieldWidget> {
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
      onChanged: (value) {
        log(value);
        //* search
        context.read<RecipesCubit>().searchRecipes(value);
      },
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hint: Text(
          "Search recipes..",
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
        prefixIcon: Icon(Icons.search),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Color(0xffFE4723)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Color(0xffFE4723)),
        ),
      ),
    );
  }
}
