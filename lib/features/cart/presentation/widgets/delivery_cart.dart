import 'package:flutter/material.dart';

class DeliveryArrive extends StatelessWidget {
  const DeliveryArrive({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 11),
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xffffccd5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Delivery in ",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),

          Text(
            "1 within Hour",
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
