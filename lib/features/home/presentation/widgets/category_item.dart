import 'package:e_commerce/features/home/data/categories.dart';
import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key});

  @override
  Widget build(BuildContext context) {
    List<Categories> categoryList = Categories.categoryList;
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(categoryList.length, (index) {
          return Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Column(
              spacing: 4,
              children: [
                SizedBox(
                  width: 56,
                  height: 56,
                  child: Image.asset(categoryList[index].img),
                ),
                Text(
                  categoryList[index].title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
