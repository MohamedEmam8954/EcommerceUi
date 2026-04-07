import 'package:e_commerce/core/constant/assets.dart';
import 'package:flutter/material.dart';

class SpecialOrders extends StatelessWidget {
  const SpecialOrders({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        spacing: 24,
        children: [
          SizedBox(
            width: 75,
            height: 60,
            child: Image.asset(Assets.resourceImagesHomeSpecialOffers),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 8,
                children: [
                  const Text(
                    "Special Offers",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(
                        color: const Color(0xffd9d9d9),
                        width: 2,
                      ),
                    ),
                    child: const Text('😱'),
                  ),
                ],
              ),

              const Text(
                "We make sure you get\n the offer you need at best prices",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
