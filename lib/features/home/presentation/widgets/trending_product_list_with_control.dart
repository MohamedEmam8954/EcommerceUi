import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/features/home/data/product_item_data.dart';
import 'package:e_commerce/features/home/presentation/widgets/trending_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TrendingProductListWithControl extends StatefulWidget {
  const TrendingProductListWithControl({super.key});

  @override
  State<TrendingProductListWithControl> createState() =>
      _TrendingProductListWithControlState();
}

class _TrendingProductListWithControlState
    extends State<TrendingProductListWithControl> {
  late ScrollController scrollController;
  @override
  void initState() {
    scrollController = ScrollController();
    super.initState();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<ProductItemData> trendingProductList =
        ProductItemData.trendingProductItem;
    return Stack(
      children: [
        SizedBox(
          height: 275,
          child: TrendingListView(
            scrollController: scrollController,
            trendingProductList: trendingProductList,
          ),
        ),

        Positioned(
          right: 0,
          bottom: 0,
          top: -40,
          child: GestureDetector(
            onTap: () {
              if (scrollController.hasClients) {
                scrollController.animateTo(
                  (scrollController.offset + 200).clamp(
                    0,
                    scrollController.position.maxScrollExtent,
                  ),
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.fastOutSlowIn,
                );
              }
            },
            child: AnimatedBuilder(
              animation: scrollController,
              builder: (context, child) {
                if (!scrollController.hasClients ||
                    !scrollController.position.hasContentDimensions) {
                  // return SizedBox();
                  return child!;
                }
                return scrollController.offset + 25 <
                        scrollController.position.maxScrollExtent
                    ? child!
                    : const SizedBox();
              },
              child: SvgPicture.asset(Assets.resourceImagesHomeArrowForward),
            ),
          ),
        ),
      ],
    );
  }
}
