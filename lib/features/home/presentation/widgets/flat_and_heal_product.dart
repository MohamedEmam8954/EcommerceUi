import 'package:e_commerce/core/constant/constant.dart';
import 'package:e_commerce/features/home/presentation/widgets/cutom_home_button.dart';
import 'package:flutter/material.dart';

class FlatAndHealContent extends StatelessWidget {
  const FlatAndHealContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          children: [
            Text(
              "Flat and Heels",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),

            Text(
              "Stand a chance to get rewarded",
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w400),
            ),
            SizedBox(height: 10),
          ],
        ),
        CustomHomeButton(
          title: "Visit now ",
          color: kprimaryColor,
          borderColor: kprimaryColor,
        ),
      ],
    );
  }
}
