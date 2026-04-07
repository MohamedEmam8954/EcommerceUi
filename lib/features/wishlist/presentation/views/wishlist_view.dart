import 'package:e_commerce/features/wishlist/presentation/widgets/wishlist_view_body.dart';
import 'package:flutter/material.dart';

class WishListView extends StatelessWidget {
  const WishListView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      extendBodyBehindAppBar: true,
      body: WishListViewBody(),
    );
  }
}
