import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/features/home/presentation/widgets/icon_label_button.dart';
import 'package:flutter/material.dart';

class WishlistHeader extends StatelessWidget {
  const WishlistHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Text(
          "52,082+ Items ",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        Spacer(),
        IconLabelButton(title: "Sort", iconPath: Assets.resourceImagesHomeSort),
        SizedBox(width: 12),
        IconLabelButton(
          title: "Filter",
          iconPath: Assets.resourceImagesHomeFilter,
        ),
      ],
    );
  }
}
