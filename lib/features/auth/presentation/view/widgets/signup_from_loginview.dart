import 'package:e_commerce/core/constant/constant.dart';
import 'package:e_commerce/core/routes/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SignUpFromLoginView extends StatelessWidget {
  const SignUpFromLoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Don't have an account? ",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            fontFamily: montserratFont,
          ),
        ),
        TextButton(
          onPressed: () {
            //! Navigate to sign up page
            GoRouter.of(context).push(AppRouter.signUpView);
          },
          style: TextButton.styleFrom(padding: EdgeInsets.zero),
          child: const Text(
            "Sign Up",
            style: TextStyle(
              color: kprimaryColor,
              fontSize: 14,
              fontFamily: montserratFont,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
