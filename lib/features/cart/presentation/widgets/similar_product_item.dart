import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SimilarProductItem extends StatelessWidget {
  const SimilarProductItem({
    super.key,
    required this.title,
    required this.icon,
  });
  final String title, icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey, width: 0.5),
      ),
      child: Row(
        spacing: 4,
        children: [
          SvgPicture.asset(icon),
          Text(
            title,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
