import 'package:e_commerce/core/constant/app_string.dart';
import 'package:e_commerce/features/auth/presentation/view/widgets/already_have_an_account.dart';
import 'package:e_commerce/features/auth/presentation/view/widgets/auth_text_header.dart';
import 'package:e_commerce/features/auth/presentation/view/widgets/continue_with_social.dart';
import 'package:e_commerce/features/auth/presentation/view/widgets/signup_text_from_field.dart';
import 'package:flutter/material.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 29),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AuthTextHeader(text: AppString.createAnAccount),
                SizedBox(height: 33),
                //! Sign up form fields
                SignUpTextFormField(),
                SizedBox(height: 40),
                ContinueWithSocial(),
                SizedBox(height: 28),
                AlreadyHaveAnAccount(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
