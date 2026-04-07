import 'package:e_commerce/features/home/presentation/widgets/product_item.dart';
import 'package:e_commerce/features/wishlist/data/wishlist_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class WishListGridView extends StatelessWidget {
  const WishListGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverMasonryGrid.count(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childCount: WishlistData.wishListItems.length,
        itemBuilder: (context, index) {
          return SizedBox(
            height: index % 2 != 1 ? 280 : 240,
            child: ProductItem(
              imgSize: index % 2 == 1 ? 109 : 150,
              productItemData: WishlistData.wishListItems[index],
              isShownRate: true,
            ),
          );
        },
      ),
    );
  }
}
