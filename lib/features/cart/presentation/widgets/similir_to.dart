import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/features/home/presentation/widgets/icon_label_button.dart';
import 'package:flutter/material.dart';

class SimilarTo extends StatefulWidget {
  const SimilarTo({super.key});

  @override
  State<SimilarTo> createState() => _SimilarToState();
}

class _SimilarToState extends State<SimilarTo> {
  final double targetValue = 64646;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Similar To",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        Row(
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: targetValue),
              duration: const Duration(seconds: 1),
              curve: Curves.easeOut,
              builder: (context, value, child) {
                return Text(
                  "${value.toInt()}+ Items",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                );
              },
            ),
            const Spacer(),
            const IconLabelButton(
              title: "Sort",
              iconPath: Assets.resourceImagesHomeSort,
            ),
            const SizedBox(width: 12),
            const IconLabelButton(
              title: "Filter",
              iconPath: Assets.resourceImagesHomeFilter,
            ),
          ],
        ),
      ],
    );
  }
}
