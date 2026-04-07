import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/core/routes/app_router.dart';
import 'package:e_commerce/core/shared/custom_buttom.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class GetStartedView extends StatelessWidget {
  const GetStartedView({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: Container(
          padding: const EdgeInsets.symmetric(horizontal: 37),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(Assets.resourceImagesHomeSplash),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Text(
                "You want\n Authentic, here\n you go!",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                "Find it here, buy it now!",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 44),
              CustomButtom(
                onTap: () {
                  GoRouter.of(
                    context,
                  ).pushReplacement(AppRouter.navigationView);
                },
                title: "Get Started",
              ),
              const SizedBox(height: 44),
            ],
          ),
        ),
      ),
    );
  }
}
