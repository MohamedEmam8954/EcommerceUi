import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/features/home/presentation/widgets/cutom_home_button.dart';
import 'package:flutter/material.dart';

class SalesItem extends StatelessWidget {
  const SalesItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(Assets.resourceImagesHomeSales),
        const Positioned(
          top: 40,
          left: 14,
          child: Text(
            "50-40% OFF",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),

        const Positioned(
          top: 70,
          left: 14,
          child: Text(
            "Now in (product)",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.white,
            ),
          ),
        ),
        const Positioned(
          top: 90,
          left: 14,
          child: Text(
            "All colours",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.white,
            ),
          ),
        ),

        const Positioned(
          top: 117,
          left: 14,
          child: CustomHomeButton(title: "Shop Now", color: Colors.transparent),
        ),
      ],
    );
  }
}
