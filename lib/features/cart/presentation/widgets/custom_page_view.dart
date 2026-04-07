import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/core/constant/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CustomPageview extends StatefulWidget {
  const CustomPageview({super.key});

  @override
  State<CustomPageview> createState() => _CustomPageviewState();
}

class _CustomPageviewState extends State<CustomPageview> {
  int activeIndex = 0;
  late PageController pageController;
  @override
  void initState() {
    pageController = PageController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 9,
      children: [
        Stack(
          children: [
            SizedBox(
              height: 213,
              child: PageView.builder(
                onPageChanged: (value) {
                  setState(() {
                    activeIndex = value;
                  });
                },
                itemCount: images.length,
                controller: pageController,
                itemBuilder: (context, index) {
                  return Image.asset(images[index], fit: BoxFit.fill);
                },
              ),
            ),
            Positioned(
              right: 10,
              top: 100,
              child: activeIndex + 1 < images.length
                  ? GestureDetector(
                      onTap: () async {
                        await pageController.nextPage(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.fastOutSlowIn,
                        );
                      },
                      child: SvgPicture.asset(
                        Assets.resourceImagesHomeArrowForward,
                      ),
                    )
                  : const SizedBox(),
            ),
            Positioned(
              left: 10,
              top: 100,
              child: activeIndex != 0
                  ? GestureDetector(
                      onTap: () async {
                        await pageController.previousPage(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.fastOutSlowIn,
                        );
                      },
                      child: SvgPicture.asset(
                        Assets.resourceImagesCartArrowBack,
                      ),
                    )
                  : const SizedBox(),
            ),
          ],
        ),

        SmoothPageIndicator(
          controller: pageController,
          count: images.length,
          axisDirection: Axis.horizontal,
          effect: const WormEffect(
            activeDotColor: kprimaryColor,
            dotHeight: 11,
            dotWidth: 11,
          ),
        ),
      ],
    );
  }

  final List<String> images = const [
    Assets.resourceImagesCartPageViewImg1,
    Assets.resourceImagesCartPageViewImg2,
    Assets.resourceImagesCartPageViewImg3,
    Assets.resourceImagesCartPageViewImg4,
    Assets.resourceImagesCartPageViewImg5,
  ];
}
