import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/features/cart/presentation/widgets/smart_services_item.dart';
import 'package:flutter/material.dart';

class SmartServices extends StatelessWidget {
  const SmartServices({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      spacing: 8,
      children: [
        SmartServicesItem(
          title: "Nearest Store",
          icon: Assets.resourceImagesCartNearstStore,
        ),
        SmartServicesItem(title: "VIP", icon: Assets.resourceImagesCartVip),
        SmartServicesItem(
          title: "Return policy",
          icon: Assets.resourceImagesCartReturnPolicy,
        ),
      ],
    );
  }
}
