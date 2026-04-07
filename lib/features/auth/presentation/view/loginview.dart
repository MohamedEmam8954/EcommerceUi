import 'package:e_commerce/core/constant/app_string.dart';
import 'package:e_commerce/features/auth/presentation/view/widgets/auth_text_header.dart';
import 'package:e_commerce/features/auth/presentation/view/widgets/continue_with_social.dart';
import 'package:e_commerce/features/auth/presentation/view/widgets/login_text_form_field.dart';
import 'package:e_commerce/features/auth/presentation/view/widgets/signup_from_loginview.dart';
import 'package:flutter/material.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: LoginviewBody());
  }
}

class LoginviewBody extends StatelessWidget {
  const LoginviewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 29),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AuthTextHeader(text: AppString.welcomeBack),
            SizedBox(height: 36),
            LoginTextFormFields(),
            SizedBox(height: 75),
            ContinueWithSocial(),
            SizedBox(height: 32),
            SignUpFromLoginView(),
          ],
        ),
      ),
    );
  }
}
