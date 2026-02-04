// features/recipe/presentation/widgets/recipe_card_widget.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yummy_app/features/recipe/data/models/recipe_model.dart';

class RecipeCardWidget extends StatelessWidget {
  const RecipeCardWidget({super.key, required this.recipe});
  final RecipeModel recipe;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, 'recipes_details_screen',arguments: recipe);
        },
        child: Card(
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadiusGeometry.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                ),
                child: Image.network(
                  recipe.image,
                  height: 150,
                  fit: BoxFit.fill,
                  width: double.infinity,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recipe.name,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 22,
                      ),
                    ),
                    Row(
                      spacing: 20,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Color(0xffFFEDD4),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              recipe.cuisine,
                              style: TextStyle(
                                color: Color(0xffD4584B),
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Color(0xffF3E8FF),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              recipe.difficulty,
                              style: TextStyle(
                                color: Colors.deepPurple,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.orange),
                        RichText(
                          text: TextSpan(
                            text: ' ${recipe.rating}',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            children: [
                              TextSpan(
                                text: ' (${recipe.reviewCount})',
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                        Spacer(),
                        Icon(Icons.timer_outlined, color: Colors.grey.shade500),
                        Text(' ${recipe.cookTimeMinutes}m'),
                        SizedBox(width: 10),
                        SvgPicture.asset(
                          'assets/icons/hot_icon.svg',
                          height: 20,
                          width: 20,
                        ),
                        Text(' ${recipe.caloriesPerServing} cal'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
