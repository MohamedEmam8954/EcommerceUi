import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomIcon extends StatelessWidget {
  const CustomIcon({
    super.key,
    required this.iconColor,
    required this.iconData,
    this.label,
    this.textColor,
    required this.onTap,
  });
  final Color iconColor;
  final String iconData;
  final String? label;
  final Color? textColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            iconData,
            colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
          ),
          label == null
              ? const SizedBox()
              : Text(
                  label!,
                  style: TextStyle(
                    fontSize: 12,
                    color: textColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
        ],
      ),
    );
  }
}
