import 'package:e_commerce/core/routes/app_router.dart';
import 'package:e_commerce/features/splashScreen/presentation/views/widgets/splash_view_body.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  initState() {
    super.initState();

    _navigateToNext(context);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SplashViewBody());
  }

  void _navigateToNext(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      GoRouter.of(context).pushReplacement(AppRouter.onBoardingScreen);
    });
  }
}
