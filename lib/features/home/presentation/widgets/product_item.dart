import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({
    super.key,
    required this.productItemData,
    this.isShownRate = false,
    this.imgSize,
  });
  final dynamic productItemData;
  final bool isShownRate;
  final double? imgSize;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: 186,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: imgSize ?? 124,
              width: 186,
              child: Image.asset(productItemData.img, fit: BoxFit.fill),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(right: 8, left: 8, bottom: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    productItemData.title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    productItemData.subTitle,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  Text(
                    "₹${productItemData.price}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  productItemData.discountedPrice == "0"
                      ? const SizedBox()
                      : Row(
                          spacing: 10,
                          children: [
                            Text(
                              "₹${productItemData.discountedPrice}",
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                            Text(
                              "${productItemData.discountedPrice}%Off",
                              style: const TextStyle(
                                color: Color(0xfffe735c),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                  isShownRate
                      ? Row(
                          spacing: 5,
                          children: [
                            StarRating(
                              rating: 3,
                              allowHalfRating: false,
                              starCount: 4,
                            ),
                            const Flexible(
                              child: FittedBox(
                                fit: BoxFit.fitWidth,
                                child: Text(
                                  "56890",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ),
                            ),
                          ],
                        )
                      : const SizedBox(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
