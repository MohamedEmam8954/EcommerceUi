import 'package:e_commerce/core/constant/app_string.dart';
import 'package:e_commerce/core/constant/assets.dart';

class Onboarding {
  final String image;
  final String title;
  final String subtitle;

  Onboarding({
    required this.image,
    required this.title,
    required this.subtitle,
  });
  static List<Onboarding> onboardingPages = [
    Onboarding(
      image: Assets.resourceImagesOnBoardingScreenOnBoardingScreen1,
      title: AppString.chooseProduct,
      subtitle: AppString.subtitle,
    ),
    Onboarding(
      image: Assets.resourceImagesOnBoardingScreenOnBoardingScreen2,
      title: AppString.makePayment,
      subtitle: AppString.subtitle,
    ),
    Onboarding(
      image: Assets.resourceImagesOnBoardingScreenOnBoardingScreen3,
      title: AppString.getYourOrder,
      subtitle: AppString.subtitle,
    ),
  ];
}
