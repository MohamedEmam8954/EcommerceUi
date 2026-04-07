import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/features/home/presentation/widgets/cutom_home_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DealOfDay extends StatelessWidget {
  const DealOfDay({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff4392f9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            children: [
              const Text(
                "Deal of the Day",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              Row(
                children: [
                  SvgPicture.asset(Assets.resourceImagesHomeAlarm),
                  const Text(
                    " 22h 55m 20s remaining",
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

          const Spacer(),
          const CustomHomeButton(title: "View All", color: Colors.transparent),
        ],
      ),
    );
  }
}
