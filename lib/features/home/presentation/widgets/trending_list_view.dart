import 'package:e_commerce/features/home/data/product_item_data.dart';
import 'package:e_commerce/features/home/presentation/widgets/product_item.dart';
import 'package:flutter/material.dart';

class TrendingListView extends StatelessWidget {
  const TrendingListView({
    super.key,
    required this.scrollController,
    required this.trendingProductList,
  });

  final ScrollController scrollController;
  final List<ProductItemData> trendingProductList;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: scrollController,
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      itemCount: trendingProductList.length,
      itemBuilder: (context, index) {
        return ProductItem(productItemData: trendingProductList[index]);
      },
    );
  }
}
