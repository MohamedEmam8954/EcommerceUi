import 'package:e_commerce/core/constant/assets.dart';

class ProductItemData {
  final String title;
  final String subTitle;
  final String price;
  final String sale;
  final String discountedPrice;
  final String img;

  const ProductItemData({
    required this.title,
    required this.subTitle,
    required this.price,
    required this.sale,
    required this.discountedPrice,
    required this.img,
  });

  static const List<ProductItemData> productList = [
    ProductItemData(
      title: "HRX by Hrithik Roshan",
      subTitle: "Neque porro quisquam est qui dolorem ipsum quia",
      price: "2499",
      sale: "50",
      discountedPrice: "4999",
      img: Assets.resourceImagesHomeProduct1,
    ),
    ProductItemData(
      title: "Women Printed Kurta",
      subTitle: "Neque porro quisquam est qui dolorem ipsum quia",
      price: "1250",
      sale: "30",
      discountedPrice: "800",
      img: Assets.resourceImagesHomeProduct3,
    ),
    ProductItemData(
      title: "watchj",
      subTitle: "Neque porro quisquam est qui dolorem ipsum quia",
      price: "1500",
      sale: "30",
      discountedPrice: "40",
      img: Assets.resourceImagesHomeProduct2,
    ),
    ProductItemData(
      title: "watchj",
      subTitle: "Neque porro quisquam est qui dolorem ipsum quia",
      price: "1500",
      sale: "30",
      discountedPrice: "40",
      img: Assets.resourceImagesHomeProduct4,
    ),
    ProductItemData(
      title: "watchj",
      subTitle: "Neque porro quisquam est qui dolorem ipsum quia",
      price: "1500",
      sale: "30",
      discountedPrice: "40",
      img: Assets.resourceImagesHomeProduct2,
    ),
  ];

  static const List<ProductItemData> trendingProductItem = [
    ProductItemData(
      title: "IWC Schaffhausen",
      subTitle: "2021 Pilot's Watch \"SIHH 2019\" 44mm",
      price: "1650",
      sale: "40",
      discountedPrice: "50",
      img: Assets.resourceImagesHomeWatch,
    ),
    ProductItemData(
      title: "Labbin White ",
      subTitle: "SneakersFor Men and Female",
      price: "1500",
      sale: "30",
      discountedPrice: "40",
      img: Assets.resourceImagesHomeManShoes,
    ),
    ProductItemData(
      title: "Mammon Women's Handbag",
      subTitle: "(Set of 3, Beige)",
      price: "1500",
      sale: "30",
      discountedPrice: "40",
      img: Assets.resourceImagesHomeHandBag,
    ),
    ProductItemData(
      title: "Do Bhai Women",
      subTitle: "Wedges Sandal (Butterfly)",
      price: "1500",
      sale: "30",
      discountedPrice: "40",
      img: Assets.resourceImagesHomeShoes,
    ),
    ProductItemData(
      title: "Lakme Enrich Matte ",
      subTitle: "Lipstick - Shade RM1(4.7gm)",
      price: "1500",
      sale: "30",
      discountedPrice: "40",
      img: Assets.resourceImagesHomeRouge,
    ),
  ];
}
