import 'dart:ui';

import 'package:e_commerce/core/constant/assets.dart';
import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';

class CustomSliverAppbar extends StatelessWidget {
  const CustomSliverAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Container(color: Colors.white.withValues(alpha: 0.2)),
          ),
        ),
      ),
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: const Color(0xffF2F2F2),
          child: SvgPicture.asset(Assets.resourceImagesHomeMenu, width: 24),
        ),
      ),

      title: SvgPicture.asset(Assets.resourceImagesLogoApp, width: 80),
      centerTitle: true,
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(Assets.resourceImagesHomeProfile, width: 48),
        ),
      ],
    );
  }
}
