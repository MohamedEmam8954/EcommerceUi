import 'package:e_commerce/core/routes/navigation/views/navigation.dart';
import 'package:e_commerce/features/auth/presentation/view/forget_password.dart';
import 'package:e_commerce/features/auth/presentation/view/loginview.dart';
import 'package:e_commerce/features/auth/presentation/view/signup_view.dart';
import 'package:e_commerce/features/cart/presentation/views/cart_view.dart';
import 'package:e_commerce/features/getstartedview/presentation/views/get_started_view.dart';
import 'package:e_commerce/features/home/presentation/view/home_view.dart';
import 'package:e_commerce/features/onBoardingScreen/presentation/view/onboarding_view.dart';
import 'package:e_commerce/features/search/presentation/views/search_view.dart';
import 'package:e_commerce/features/settings/presentation/views/settings.dart';
import 'package:e_commerce/features/splashScreen/presentation/views/splash_view.dart';
import 'package:e_commerce/features/wishlist/presentation/views/wishlist_view.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const String splashView = '/';
  static const String onBoardingScreen = "/onBoardingScreen";
  static const String loginView = "/loginView";
  static const String signUpView = "/signUpView";
  static const String forgetPasswordView = "/forgetPasswordView";
  static const String getStartedView = "/getStartedView";
  static const String homeView = "/homeView";
  static const String navigationView = "/NavigationView";

  static GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: splashView,
        builder: (BuildContext context, GoRouterState state) {
          return const SplashView();
        },
      ),

      GoRoute(
        path: onBoardingScreen,
        builder: (BuildContext context, GoRouterState state) {
          return const OnBoardingView();
        },
      ),

      GoRoute(
        path: loginView,
        builder: (BuildContext context, GoRouterState state) {
          return const LoginView();
        },
      ),
      GoRoute(
        path: signUpView,
        builder: (context, state) => const SignupView(),
      ),

      GoRoute(
        path: forgetPasswordView,
        builder: (context, state) => const ForgetPasswordView(),
      ),
      GoRoute(
        path: getStartedView,
        builder: (context, state) => const GetStartedView(),
      ),
      GoRoute(path: homeView, builder: (context, state) => const HomeView()),
      GoRoute(
        path: navigationView,
        builder: (context, state) => const NavagationApp(),
      ),
    ],
  );
}

Map<String, Widget> pages = {
  "Home": const HomeView(),
  "Wishlist": const WishListView(),
  "Cart": const CartView(),
  "Search": const SearchView(),
  "Setting": const SettingView(),
};
