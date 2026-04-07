import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/core/constant/constant.dart';
import 'package:e_commerce/features/home/presentation/widgets/cutom_home_button.dart';
import 'package:flutter/material.dart';

class HotSummerSale extends StatelessWidget {
  const HotSummerSale({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        spacing: 8,
        children: [
          Image.asset(Assets.resourceImagesHomeHotSummerSale),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "New Arrivals ",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text("Summer’ 25 Collections"),
                  ],
                ),
                Spacer(),
                CustomHomeButton(title: "View all", color: kprimaryColor),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
