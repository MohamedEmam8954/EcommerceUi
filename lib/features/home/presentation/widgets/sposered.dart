import 'package:e_commerce/core/constant/assets.dart';
import 'package:flutter/material.dart';

class Sponserd extends StatelessWidget {
  const Sponserd({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: const BoxDecoration(color: Colors.white),
      child: Column(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Sponserd",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
          ),
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(12),
            child: Image.asset(
              Assets.resourceImagesHomeProductSale,
              fit: BoxFit.fill,
            ),
          ),
          const SizedBox(height: 12),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "up to 50% Off",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              RotatedBox(quarterTurns: 2, child: Icon(Icons.arrow_back_ios)),
            ],
          ),
        ],
      ),
    );
  }
}
