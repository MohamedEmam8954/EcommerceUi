import 'package:e_commerce/core/constant/app_string.dart';
import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/core/constant/constant.dart';
import 'package:e_commerce/core/routes/app_router.dart';
import 'package:e_commerce/core/shared/custom_buttom.dart';
import 'package:e_commerce/core/shared/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginTextFormFields extends StatefulWidget {
  const LoginTextFormFields({super.key});

  @override
  State<LoginTextFormFields> createState() => _LoginTextFormFieldsState();
}

class _LoginTextFormFieldsState extends State<LoginTextFormFields> {
  bool isObscure = false;
  var formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formkey,
      child: Column(
        children: [
          CustomTextFormField(
            hintText: AppString.userNameorEmail,
            prefixIcon: Assets.resourceImagesAuthLoginUser,
            validator: (value) {
              if (value?.isEmpty ?? true) {
                return AppString.pleaseEnterYourUserNameOrEmail;
              }
              return null;
            },
            onChanged: (String p1) {},
          ),
          const SizedBox(height: 31),
          CustomTextFormField(
            isObscure: isObscure,
            onTapEye: () {
              isObscure = !isObscure;
              setState(() {});
            },
            keyboardType: TextInputType.number,
            hintText: AppString.password,
            prefixIcon: Assets.resourceImagesAuthLoginPassword,
            isSuffixIcon: true,
            validator: (value) {
              if (value?.isEmpty ?? true) {
                return AppString.pleaseEnterYourPassword;
              }
              return null;
            },
            onChanged: (String p1) {},
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                GoRouter.of(context).push(AppRouter.forgetPasswordView);
              },
              child: const Text(
                AppString.forgotPassword,
                style: TextStyle(
                  color: kprimaryColor,
                  fontSize: 14,
                  fontFamily: montserratFont,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          CustomButtom(
            onTap: () {
              // if (formkey.currentState!.validate()) {
              //   // Process data.
              // }

              GoRouter.of(context).push(AppRouter.getStartedView);
            },
            title: AppString.login,
          ),
        ],
      ),
    );
  }
}
