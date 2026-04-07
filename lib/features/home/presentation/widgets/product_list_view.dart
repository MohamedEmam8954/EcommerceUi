import 'package:e_commerce/features/home/data/product_item_data.dart';
import 'package:e_commerce/features/home/presentation/widgets/product_item.dart';
import 'package:flutter/material.dart';

class ProductListView extends StatelessWidget {
  const ProductListView({
    super.key,
    this.scrollController,
    required this.productItemList,
  });

  final ScrollController? scrollController;
  final List<ProductItemData> productItemList;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: scrollController,
      physics: const BouncingScrollPhysics(),
      scrollDirection: Axis.horizontal,
      itemCount: productItemList.length,
      itemBuilder: (context, index) {
        return ProductItem(
          productItemData: productItemList[index],
          isShownRate: true,
        );
      },
    );
  }
}
