import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ShopActionItem extends StatelessWidget {
  const ShopActionItem({
    super.key,
    required this.color,
    required this.img,
    required this.icon,
    required this.title,
    required this.shadowColor,
  });
  final List<Color> color;
  final String img, icon, title;
  final Color shadowColor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: color,
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0.1, 0.5, 0.9],
            ),
            boxShadow: [
              BoxShadow(
                color: shadowColor,
                blurRadius: 1,

                offset: const Offset(0, 2),
              ),
            ],
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              bottomLeft: Radius.circular(20),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(width: 40),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        Stack(
          alignment: Alignment.center,
          children: [SvgPicture.asset(img), SvgPicture.asset(icon)],
        ),
      ],
    );
  }
}
