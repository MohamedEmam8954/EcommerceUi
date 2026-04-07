import 'package:e_commerce/core/constant/assets.dart';

class IconLabel {
  final String icon;
  final String? label;

  IconLabel({required this.icon, this.label});

  static List<IconLabel> iconsList = [
    IconLabel(icon: Assets.resourceImagesHomeHome, label: "Home"),
    IconLabel(icon: Assets.resourceImagesHomeHeart, label: "Wishlist"),

    IconLabel(icon: Assets.resourceImagesHomeSearch, label: "Search"),
    IconLabel(icon: Assets.resourceImagesHomeSettings, label: "Setting"),
  ];
}
