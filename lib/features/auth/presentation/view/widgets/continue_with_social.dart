import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/features/auth/presentation/view/widgets/custom_social_box.dart';
import 'package:flutter/material.dart';

class ContinueWithSocial extends StatelessWidget {
  const ContinueWithSocial({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "-Or continue with-",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 10,
          children: [
            CustomSocialBox(
              onTap: () {},
              img: Assets.resourceImagesAuthLoginFacebook,
            ),
            CustomSocialBox(
              onTap: () {},
              img: Assets.resourceImagesAuthLoginApple,
            ),
            CustomSocialBox(
              onTap: () {},
              img: Assets.resourceImagesAuthLoginGoogle,
            ),
          ],
        ),
      ],
    );
  }
}
