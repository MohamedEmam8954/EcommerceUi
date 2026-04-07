import 'dart:ui';

import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/features/home/presentation/widgets/home_text_field.dart';
import 'package:e_commerce/features/wishlist/presentation/widgets/wish_list_header.dart';
import 'package:e_commerce/features/wishlist/presentation/widgets/wishlist_gridview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class WishListViewBody extends StatelessWidget {
  const WishListViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          pinned: true,
          leading: SvgPicture.asset(
            Assets.resourceImagesHomeMenu,
            width: 18,
            height: 12,
            fit: BoxFit.scaleDown,
          ),
          flexibleSpace: FlexibleSpaceBar(
            background: ClipRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                child: Container(color: Colors.white.withValues(alpha: 0.2)),
              ),
            ),
          ),

          title: SvgPicture.asset(Assets.resourceImagesLogoApp, width: 80),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(Assets.resourceImagesHomeProfile, width: 48),
            ),
          ],
        ),
        gap(),
        sliverBox(const HomeTextField()),
        gap(),
        sliverBox(const WishlistHeader()),
        gap(),
        const WishListGridView(),
      ],
    );
  }

  SliverToBoxAdapter sliverBox(Widget child) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: child,
      ),
    );
  }

  Widget gap() {
    return const SliverToBoxAdapter(child: SizedBox(height: 16));
  }
}
