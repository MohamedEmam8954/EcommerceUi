import 'package:e_commerce/features/home/presentation/widgets/carousel_sliderList.dart';
import 'package:e_commerce/features/home/presentation/widgets/category_item.dart';
import 'package:e_commerce/features/home/presentation/widgets/custom_sliverappbar.dart';
import 'package:e_commerce/features/home/presentation/widgets/deal_of_day.dart';
import 'package:e_commerce/features/home/presentation/widgets/flat_and_heal.dart';
import 'package:e_commerce/features/home/presentation/widgets/home_text_field.dart';
import 'package:e_commerce/features/home/presentation/widgets/hot_summer_sale.dart';
import 'package:e_commerce/features/home/presentation/widgets/product_carsouel_with_control.dart';
import 'package:e_commerce/features/home/presentation/widgets/special_orders.dart';
import 'package:e_commerce/features/home/presentation/widgets/sposered.dart';
import 'package:e_commerce/features/home/presentation/widgets/title_with_action.dart';
import 'package:e_commerce/features/home/presentation/widgets/trending_product.dart';
import 'package:e_commerce/features/home/presentation/widgets/trending_product_list_with_control.dart';
import 'package:flutter/material.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const CustomSliverAppbar(),
        sliverBox(const SizedBox(height: 16)),
        sliverBox(const HomeTextField()),
        sliverBox(const SizedBox(height: 16)),
        sliverBox(const TitleWithActions()),
        sliverBox(const SizedBox(height: 24)),
        sliverBox(const CategoryItem()),
        sliverBox(const SizedBox(height: 16)),
        sliverBox(const CarouselsliderList()),
        sliverBox(const SizedBox(height: 24)),
        sliverBox(const DealOfDay()),
        sliverBox(const SizedBox(height: 16)),
        sliverBox(const ProductCarsouelWithControl()),
        sliverBox(const SizedBox(height: 28)),
        sliverBox(const SpecialOrders()),
        sliverBox(const SizedBox(height: 16)),
        sliverBox(const FlatAndHeals()),
        sliverBox(const SizedBox(height: 16)),
        sliverBox(const TrendingProducts()),
        sliverBox(const SizedBox(height: 16)),
        sliverBox(const TrendingProductListWithControl()),
        sliverBox(const SizedBox(height: 16)),
        sliverBox(const HotSummerSale()),
        sliverBox(const SizedBox(height: 16)),
        sliverBox(const Sponserd()),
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
}
