import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/features/home/presentation/widgets/flat_and_heal_product.dart';
import 'package:flutter/material.dart';

class FlatAndHeals extends StatelessWidget {
  const FlatAndHeals({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 171,
          decoration: const BoxDecoration(color: Colors.white),
          child: Row(
            children: [
              Image.asset(Assets.resourceImagesHomeLinarColor),
              Image.asset(Assets.resourceImagesHomeStars),
            ],
          ),
        ),
        Positioned(
          left: 20,
          top: 20,
          child: Image.asset(
            Assets.resourceImagesHomeHeal,
            width: 150,
            height: 120,
          ),
        ),
        const Positioned(right: 5, bottom: 20, child: FlatAndHealContent()),
      ],
    );
  }
}
