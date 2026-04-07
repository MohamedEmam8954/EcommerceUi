import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AlreadyHaveAnAccount extends StatelessWidget {
  const AlreadyHaveAnAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text.rich(
        TextSpan(
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
          children: [
            const TextSpan(text: "Already have an account? "),
            TextSpan(
              text: "Login",
              style: const TextStyle(
                color: Color(0xffFF4B26),
                decoration: TextDecoration.underline,
                decorationColor: Color(0xffFF4B26),
                decorationThickness: 1.5,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  GoRouter.of(context).pop();
                },
            ),
          ],
        ),
      ),
    );
  }
}
