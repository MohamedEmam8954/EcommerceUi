import 'package:e_commerce/features/cart/presentation/widgets/custom_read_more.dart';
import 'package:e_commerce/features/cart/presentation/widgets/delivery_cart.dart';
import 'package:e_commerce/features/cart/presentation/widgets/shop_action.dart';
import 'package:e_commerce/features/cart/presentation/widgets/similar_product.dart';
import 'package:e_commerce/features/cart/presentation/widgets/similir_to.dart';
import 'package:e_commerce/features/cart/presentation/widgets/smart_services.dart';
import 'package:e_commerce/features/home/data/product_item_data.dart';
import 'package:e_commerce/features/home/presentation/widgets/product_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';

class PageContent extends StatelessWidget {
  const PageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "NIke Sneakers",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        const Text(
          "Vision Alta Men’s Shoes Size (All Colours)",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
        ),

        Row(
          spacing: 8,
          children: [
            StarRating(rating: 3.5, allowHalfRating: false, starCount: 4),
            const Text(
              "56,890",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xff828282),
              ),
            ),
          ],
        ),

        const Row(
          spacing: 8,
          children: [
            Text(
              "₹2,999",
              style: TextStyle(
                decoration: TextDecoration.lineThrough,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),

            Text(
              "₹1,500",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),

            Text(
              "50% Off",
              style: TextStyle(
                color: Color(0xffFA7189),
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const Text(
          "Product Details",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        ),
        const CustomReadMore(
          text:
              "Perhaps the most iconic sneaker of all-time, this original \"Chicago\"? colorway is the cornerstone to any sneaker collection. Made famous in 1985 by Michael Jordan, the shoe has stood the test of time, becoming the most famous colorway of the Air Jordan 1. This 2015 release saw the ...Perhaps the most iconic sneaker of all-time, this original \"Chicago\"? colorway is the cornerstone to any sneaker collection. Made famous in 1985 by Michael Jordan, the shoe has stood the test of time, becoming the most famous colorway of the Air Jordan 1. This 2015 release saw the ...Perhaps the most iconic sneaker of all-time, this original \"Chicago\"? colorway is the cornerstone to any sneaker collection. Made famous in 1985 by Michael Jordan, the shoe has stood the test of time, becoming the most famous colorway of the Air Jordan 1. This 2015 release saw the ...",
        ),
        const SizedBox(height: 8),
        const SmartServices(),
        const SizedBox(height: 12),
        const ShopAction(),
        const SizedBox(height: 12),
        const DeliveryArrive(),
        const SizedBox(height: 18),
        const SimilarProducts(),
        const SizedBox(height: 18),
        const SimilarTo(),
        const SizedBox(
          height: 275,
          child: ProductListView(productItemList: ProductItemData.productList),
        ),
      ],
    );
  }
}
