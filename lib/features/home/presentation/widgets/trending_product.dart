import 'package:e_commerce/core/constant/constant.dart';
import 'package:e_commerce/features/home/presentation/widgets/cutom_home_button.dart';
import 'package:flutter/material.dart';

class TrendingProducts extends StatelessWidget {
  const TrendingProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kprimaryColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            children: [
              Text(
                "Trending Products ",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              Row(
                spacing: 4,
                children: [
                  Icon(Icons.calendar_month, color: Colors.white),
                  Text(
                    "Last Date 29/02/22",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),

          Spacer(),
          CustomHomeButton(title: "View All", color: Colors.transparent),
        ],
      ),
    );
  }
}
