import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/features/cart/presentation/widgets/shop_action_item.dart';
import 'package:flutter/material.dart';

class ShopAction extends StatelessWidget {
  const ShopAction({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      spacing: 12,
      children: [
        ShopActionItem(
          shadowColor: Colors.blue,
          color: [Colors.blueAccent, Color(0xff2462c2), Color(0xff174aa3)],
          img: Assets.resourceImagesCartShopImg,
          icon: Assets.resourceImagesCartCart,
          title: "Go to cart",
        ),
        ShopActionItem(
          shadowColor: Colors.green,
          color: [Colors.greenAccent, Color(0xff4CAF50), Color(0xff4CAF50)],
          img: Assets.resourceImagesCartCartImg,
          icon: Assets.resourceImagesCartBuy,
          title: "Buy Now",
        ),
      ],
    );
  }
}
