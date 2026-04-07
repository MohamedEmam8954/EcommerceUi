import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_commerce/features/home/presentation/widgets/sales_item.dart';
import 'package:flutter/material.dart';

import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class CarouselsliderList extends StatefulWidget {
  const CarouselsliderList({super.key});

  @override
  State<CarouselsliderList> createState() => _CarouselsliderListState();
}

class _CarouselsliderListState extends State<CarouselsliderList> {
  int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          items: List.generate(
            4,
            (index) => const Padding(
              padding: EdgeInsets.only(left: 5),
              child: SalesItem(),
            ),
          ),
          options: CarouselOptions(
            height: 189,
            viewportFraction: 1,
            initialPage: 0,
            onPageChanged: (index, reason) {
              activeIndex = index;
              setState(() {});
            },
            reverse: false,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            autoPlayCurve: Curves.fastOutSlowIn,
            scrollDirection: Axis.horizontal,
          ),
        ),
        AnimatedSmoothIndicator(
          activeIndex: activeIndex,
          count: 4,
          effect: const WormEffect(
            activeDotColor: Color(0xffffa3b3),
            dotHeight: 12,
            dotWidth: 12,
          ),
        ),
      ],
    );
  }
}
