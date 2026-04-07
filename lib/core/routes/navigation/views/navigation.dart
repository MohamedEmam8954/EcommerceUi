import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/core/constant/constant.dart';
import 'package:e_commerce/core/routes/app_router.dart';
import 'package:e_commerce/core/routes/navigation/widgets/custom_icon.dart';
import 'package:e_commerce/core/shared/icon_label.dart';
import 'package:flutter/material.dart';

class NavagationApp extends StatefulWidget {
  const NavagationApp({super.key});

  @override
  State<NavagationApp> createState() => _NavagationAppState();
}

class _NavagationAppState extends State<NavagationApp> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        height: 76,
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -1),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(IconLabel.iconsList.length, (index) {
                return Row(
                  children: [
                    CustomIcon(
                      label: IconLabel.iconsList[index].label,
                      iconColor: getColor(index),
                      iconData: IconLabel.iconsList[index].icon,
                      textColor: getColor(index),
                      onTap: () {
                        currentIndex = index;
                        setState(() {});
                      },
                    ),
                    index == 1 ? const SizedBox(width: 60) : const SizedBox(),
                  ],
                );
              }),
            ),
            Positioned(
              top: -25,
              left: 0,
              right: 0,
              child: CircleAvatar(
                backgroundColor: currentIndex == 5
                    ? kprimaryColor
                    : Colors.white,
                radius: 28,
                child: CustomIcon(
                  onTap: () {
                    currentIndex = 5;
                    setState(() {});
                  },
                  iconColor: currentIndex == 5 ? Colors.white : Colors.black,
                  iconData: Assets.resourceImagesHomeShoppingCart,
                ),
              ),
            ),
          ],
        ),
      ),
      body:
          pages[currentIndex == 5
              ? "Cart"
              : IconLabel.iconsList[currentIndex].label],
    );
  }

  Color getColor(int index) {
    return currentIndex == index ? kprimaryColor : Colors.black;
  }
}
