// features/recipe/presentation/screens/recipes_details_screen.dart
import 'package:flutter/material.dart';
import 'package:yummy_app/features/recipe/data/models/recipe_model.dart';

class RecipesDetailsScreen extends StatefulWidget {
  const RecipesDetailsScreen({super.key});

  @override
  State<RecipesDetailsScreen> createState() => _RecipesDetailsScreenState();
}

class _RecipesDetailsScreenState extends State<RecipesDetailsScreen> {
  int _currentStep = 0;

  @override
  Widget build(BuildContext context) {
    final RecipeModel recipe =
        ModalRoute.of(context)!.settings.arguments as RecipeModel;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Hero Image Section
          _buildHeroImageSection(recipe: recipe),

          // Recipe Info Section
          SliverToBoxAdapter(child: _buildRecipeInfoSection(recipe: recipe)),

          // Ingredients Section
          SliverToBoxAdapter(child: _buildIngredientsSection(recipe: recipe)),

          // Instructions Section with Stepper
          SliverToBoxAdapter(
            child: _buildInstructionsSection(instructions: recipe.instructions),
          ),
        ],
      ),
    );
  }

  // Hero Image Section
  Widget _buildHeroImageSection({required RecipeModel recipe}) {
    return SliverAppBar(
      expandedHeight: 250,
      pinned: true,
      backgroundColor: const Color(0xFF2D5F5D),
      leading: IconButton(
        icon: const CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.arrow_back, color: Colors.black),
        ),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: const CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.share, color: Colors.black),
          ),
          onPressed: () {},
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(recipe.image, fit: BoxFit.cover),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.3)],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Recipe Info Section
  Widget _buildRecipeInfoSection({required RecipeModel recipe}) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            recipe.name,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              ...List.generate(
                5,
                (index) => Icon(
                  index < 4 ? Icons.star : Icons.star_border,
                  color: Colors.orange,
                  size: 20,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${recipe.rating} (${recipe.reviewCount} reviews)',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatCard(
                icon: Icons.timer_outlined,
                value: recipe.cookTimeMinutes.toString(),
                label: 'Cooked Time',
                color: Colors.orange,
              ),
              _buildStatCard(
                icon: Icons.restaurant,
                value: recipe.servings.toString(),
                label: 'Serving',
                color: Colors.orange,
              ),
              _buildStatCard(
                icon: Icons.local_fire_department_outlined,
                value: recipe.caloriesPerServing.toString(),
                label: 'Kcal',
                color: Colors.red,
              ),
              _buildStatCard(
                icon: Icons.signal_cellular_alt,
                value: recipe.difficulty,
                label: '',
                color: Colors.green,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        if (label.isNotEmpty)
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  // Ingredients Section
  Widget _buildIngredientsSection({required RecipeModel recipe}) {
    final List<String> ingredients = recipe.ingredients;

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ingredients',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 400,
            child: ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              itemCount: ingredients.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    color: Color(0xffFBFBFA),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.circle_outlined,
                            color: Colors.deepOrange,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          ingredients[index],
                          style: const TextStyle(
                            fontSize: 15,
                            height: 1.5,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Instructions Section with Stepper
  Widget _buildInstructionsSection({required List<String> instructions}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Instructions',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Theme(
            data: ThemeData(
              colorScheme: ColorScheme.light(primary: Colors.orange),
            ),
            child: Stepper(
              currentStep: _currentStep,
              onStepTapped: (step) {
                setState(() {
                  _currentStep = step;
                });
              },
              onStepContinue: () {
                if (_currentStep < 3) {
                  setState(() {
                    _currentStep++;
                  });
                }
              },
              onStepCancel: () {
                if (_currentStep > 0) {
                  setState(() {
                    _currentStep--;
                  });
                }
              },
              controlsBuilder: (context, details) {
                return Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Row(
                    children: [
                      if (_currentStep < 3)
                        ElevatedButton(
                          onPressed: details.onStepContinue,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text('Continue'),
                        ),
                      const SizedBox(width: 12),
                      if (_currentStep > 0)
                        TextButton(
                          onPressed: details.onStepCancel,
                          child: const Text('Back'),
                        ),
                    ],
                  ),
                );
              },
              steps: [
                Step(
                  title: Text(
                    instructions[0],
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  content: const Text(
                    'Peel and slice the bananas. Place them in the freezer for at least 2 hours. Measure out the almond milk, Greek yogurt, honey, and vanilla extract.',
                  ),
                  isActive: _currentStep >= 0,
                  state: _currentStep > 0
                      ? StepState.complete
                      : StepState.indexed,
                ),
                Step(
                  title: Text(
                    instructions[1],
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  content: const Text(
                    'Place the frozen banana slices in a blender. Add the almond milk, Greek yogurt, honey, and vanilla extract. Blend on high speed for 45-60 seconds until smooth and creamy.',
                  ),
                  isActive: _currentStep >= 1,
                  state: _currentStep > 1
                      ? StepState.complete
                      : StepState.indexed,
                ),
                Step(
                  title: Text(
                    instructions[2],
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  content: const Text(
                    'Continue blending until the mixture reaches a smooth, creamy consistency. If the smoothie is too thick, add a splash more almond milk. If it\'s too thin, add more frozen banana.',
                  ),
                  isActive: _currentStep >= 2,
                  state: _currentStep > 2
                      ? StepState.complete
                      : StepState.indexed,
                ),
                Step(
                  title: Text(
                    instructions[3],
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  content: const Text(
                    'Pour the smoothie into glasses and garnish with a sprinkle of cinnamon or a banana slice. Serve immediately for the best taste and texture. Enjoy immediately!',
                  ),
                  isActive: _currentStep >= 3,
                  state: _currentStep > 3
                      ? StepState.complete
                      : StepState.indexed,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
