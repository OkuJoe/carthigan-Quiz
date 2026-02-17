import 'package:ani_quiz/data/category_data.dart';
import 'package:ani_quiz/data/dummy_data.dart';

import 'package:ani_quiz/widgets/grid_item.dart';
import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key,required this.onSelectCategory});
  final void Function(CategoryData category) onSelectCategory;

 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Pick Your Genre',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: GridView(
        padding: EdgeInsets.all(24),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.5,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
        ),
        children: [for (final category in dummyData)
        GridItem(category: category,onSelectCategory: onSelectCategory,)
        ],
      ),
    );
  }
}
