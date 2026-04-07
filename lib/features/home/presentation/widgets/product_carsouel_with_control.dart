import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/features/home/data/product_item_data.dart';
import 'package:e_commerce/features/home/presentation/widgets/product_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProductCarsouelWithControl extends StatefulWidget {
  const ProductCarsouelWithControl({super.key});

  @override
  State<ProductCarsouelWithControl> createState() =>
      _ProductCarsouelWithControlState();
}

class _ProductCarsouelWithControlState
    extends State<ProductCarsouelWithControl> {
  late ScrollController scrollController;
  var productItemList = ProductItemData.productList;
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
    return Stack(
      children: [
        SizedBox(
          height: 275,
          child: ProductListView(
            scrollController: scrollController,
            productItemList: productItemList,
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
                  curve: Curves.easeIn,
                );
              }
            },
            child: AnimatedBuilder(
              animation: scrollController,
              builder: (context, child) {
                if (!scrollController.hasClients ||
                    !scrollController.position.hasContentDimensions) {
                  // return const SizedBox();
                  return child!;
                }

                final postion = scrollController.position;
                final maxScroll = postion.maxScrollExtent;
                return scrollController.offset < maxScroll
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
