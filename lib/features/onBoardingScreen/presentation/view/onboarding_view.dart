import 'package:e_commerce/core/constant/app_string.dart';
import 'package:e_commerce/core/constant/constant.dart';
import 'package:e_commerce/core/routes/app_router.dart';
import 'package:e_commerce/features/onBoardingScreen/data/onboarding.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingView extends StatelessWidget {
  const OnBoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: OnBoardingViewBody());
  }
}

class OnBoardingViewBody extends StatefulWidget {
  const OnBoardingViewBody({super.key});

  @override
  State<OnBoardingViewBody> createState() => _OnBoardingViewBodyState();
}

class _OnBoardingViewBodyState extends State<OnBoardingViewBody> {
  late PageController controller;
  int pageIndex = 0;
  @override
  void initState() {
    controller = PageController(initialPage: pageIndex);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 10),
        child: Column(
          children: [
            // ! counter , skip button
            OnboardingHeader(pageIndex: pageIndex),
            //! pageView code
            Expanded(
              child: OnboardingPageView(
                controller: controller,
                onPageChanged: (index) {
                  setState(() {
                    pageIndex = index + 1;
                  });
                },
              ),
            ),
            //! bottom actions
            OnBoadringPageActions(controller: controller, pageIndex: pageIndex),
            const SizedBox(height: 23),
          ],
        ),
      ),
    );
  }
}

class OnBoadringPageActions extends StatelessWidget {
  const OnBoadringPageActions({
    super.key,
    required this.controller,
    required this.pageIndex,
  });
  final PageController controller;
  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        pageIndex > 1
            ? OnBoardingButton(
                color: const Color(0xffa0a0a1),
                text: AppString.prev,
                onTap: () {
                  goToPreviousPage();
                },
              )
            : const SizedBox(),
        Align(
          alignment: Alignment.center,
          child: SmoothPageIndicator(
            controller: controller,
            count: Onboarding.onboardingPages.length,
            axisDirection: Axis.horizontal,
            effect: const ExpandingDotsEffect(
              dotWidth: 10,
              dotHeight: 10,
              spacing: 10,
              activeDotColor: Color(0xff17223b),
            ),
          ),
        ),

        OnBoardingButton(
          text: pageIndex == 3 ? AppString.getStarted : AppString.next,
          onTap: () {
            goToNextPage(context);
          },
        ),
      ],
    );
  }

  void goToPreviousPage() {
    if (pageIndex > 1) {
      controller.previousPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  void goToNextPage(BuildContext context) {
    if (pageIndex < Onboarding.onboardingPages.length) {
      controller.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      GoRouter.of(context).pushReplacement(AppRouter.loginView);
    }
  }
}

class OnboardingPageView extends StatelessWidget {
  const OnboardingPageView({
    super.key,
    required this.controller,
    this.onPageChanged,
  });

  final PageController controller;
  final void Function(int)? onPageChanged;
  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      itemCount: 3,
      reverse: false,
      controller: controller,
      onPageChanged: onPageChanged,
      itemBuilder: (context, index) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              height: 233,
              width: 300,
              Onboarding.onboardingPages[index].image,
              fit: BoxFit.fill,
            ),
            const SizedBox(height: 15),
            Text(
              Onboarding.onboardingPages[index].title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                fontFamily: montserratFont,
              ),
            ),
            Text(
              Onboarding.onboardingPages[index].subtitle,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                fontFamily: montserratFont,
              ),
            ),
          ],
        );
      },
    );
  }
}

class OnBoardingButton extends StatelessWidget {
  const OnBoardingButton({
    super.key,

    required this.text,
    this.color,
    required this.onTap,
  });

  final String text;
  final Color? color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ).copyWith(overlayColor: WidgetStateProperty.all(Colors.transparent)),
      onPressed: onTap,
      child: Text(
        text,
        style: TextStyle(
          color: color ?? const Color(0xffF83758),
          fontSize: 18,
          fontFamily: montserratFont,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class OnboardingHeader extends StatelessWidget {
  const OnboardingHeader({super.key, required this.pageIndex});
  final int pageIndex;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: "$pageIndex/", style: counterStyle()),
              TextSpan(text: "3", style: counterStyle(Colors.black)),
            ],
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: () =>
              GoRouter.of(context).pushReplacement(AppRouter.loginView),
          child: const Text(
            AppString.skip,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  TextStyle counterStyle([Color? color]) {
    return TextStyle(
      fontFamily: montserratFont,
      color: color ?? const Color(0xffa0a0a1),
      fontSize: 18,
      fontWeight: FontWeight.w400,
    );
  }
}
