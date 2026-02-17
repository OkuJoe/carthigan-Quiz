import 'package:ani_quiz/data/category_data.dart';
import 'package:flutter/material.dart';
import 'package:ani_quiz/screens/questions_screen.dart';

class GridItem extends StatelessWidget {
  const GridItem({super.key, required this.category,required this.onSelectCategory});

  final CategoryData category;
  final void Function(CategoryData category) onSelectCategory;

  void selectCategory(BuildContext context) {
    Navigator.push(
      context, 
      MaterialPageRoute(
        // FIX: Removed 'const' here because the function (String answer){} is not constant
        builder: (ctx) => QuestionsScreen(
          onSelectAnswer: (String answer) {
             print('Selected: $answer'); // Added a print so you can test it
          },
        ), 
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onSelectCategory(category);
      },
      splashColor: Theme.of(context).colorScheme.onPrimary,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              category.color.withOpacity(0.55),
              category.color.withOpacity(0.9),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Text(
          category.title,
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}