import 'package:e_commerce/core/constant/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomSocialBox extends StatelessWidget {
  const CustomSocialBox({super.key, required this.onTap, required this.img});
  final VoidCallback onTap;
  final String img;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: kprimaryColor, width: 2),
        ),
        child: SvgPicture.asset(img),
      ),
    );
  }
}
