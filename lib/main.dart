import 'package:e_commerce/core/constant/constant.dart';
import 'package:e_commerce/core/routes/app_router.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const EcommerceApp());
}

class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light().copyWith(
        textTheme: ThemeData.light().textTheme.apply(
          fontFamily: montserratFont,
        ),
      ),
      routerConfig: AppRouter.router,
    );
  }
}
