import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/features/cart/presentation/widgets/similar_product_item.dart';
import 'package:flutter/material.dart';

class SimilarProducts extends StatelessWidget {
  const SimilarProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      spacing: 8,
      children: [
        Expanded(
          child: SimilarProductItem(
            title: "Similar Products",
            icon: Assets.resourceImagesCartView,
          ),
        ),
        SimilarProductItem(
          title: "Add to Compare",
          icon: Assets.resourceImagesCartAdd,
        ),
      ],
    );
  }
}
