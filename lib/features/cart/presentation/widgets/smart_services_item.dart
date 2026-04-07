import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SmartServicesItem extends StatelessWidget {
  const SmartServicesItem({super.key, required this.icon, required this.title});
  final String icon, title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 1.5),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        spacing: 4,
        children: [
          SizedBox(width: 20, height: 20, child: SvgPicture.asset(icon)),
          Text(
            title,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
