import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/features/home/presentation/widgets/icon_label_button.dart';
import 'package:flutter/material.dart';

class TitleWithActions extends StatelessWidget {
  const TitleWithActions({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Text(
          "All Featured",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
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
