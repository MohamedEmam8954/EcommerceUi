import 'package:e_commerce/core/constant/assets.dart';

class Categories {
  final String img;
  final String title;
  const Categories({required this.img, required this.title});

  static List<Categories> categoryList = [
    const Categories(img: Assets.resourceImagesHomeBeauty, title: "Beauty"),
    const Categories(img: Assets.resourceImagesHomeFashion, title: "Fashion"),
    const Categories(img: Assets.resourceImagesHomeKids, title: "Kids"),
    const Categories(img: Assets.resourceImagesHomeMens, title: "Mens"),
    const Categories(img: Assets.resourceImagesHomeWomans, title: "Womans"),
  ];
}
