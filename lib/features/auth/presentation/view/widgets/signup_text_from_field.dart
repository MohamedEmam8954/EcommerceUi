import 'package:e_commerce/core/constant/app_string.dart';
import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/core/shared/custom_buttom.dart';
import 'package:e_commerce/core/shared/custom_text_form_field.dart';
import 'package:flutter/material.dart';

class SignUpTextFormField extends StatefulWidget {
  const SignUpTextFormField({super.key});

  @override
  State<SignUpTextFormField> createState() => _SignUpTextFormFieldState();
}

class _SignUpTextFormFieldState extends State<SignUpTextFormField> {
  bool isObscurePassword = false;
  bool isObscureConfirmPassword = false;
  var formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formkey,
      child: Column(
        children: [
          CustomTextFormField(
            onChanged: (val) {},
            hintText: AppString.userNameorEmail,
            prefixIcon: Assets.resourceImagesAuthLoginUser,
            validator: (value) {
              if (value?.isEmpty ?? true) {
                return AppString.pleaseEnterYourUserNameOrEmail;
              }
              return null;
            },
          ),
          const SizedBox(height: 31),
          CustomTextFormField(
            keyboardType: TextInputType.number,
            onChanged: (val) {},
            hintText: AppString.password,
            prefixIcon: Assets.resourceImagesAuthLoginPassword,
            isSuffixIcon: true,
            onTapEye: () {
              setState(() {
                isObscurePassword = !isObscurePassword;
              });
            },
            isObscure: isObscurePassword,
            validator: (value) {
              if (value?.isEmpty ?? true) {
                return AppString.pleaseEnterYourPassword;
              }
              return null;
            },
          ),
          const SizedBox(height: 31),
          CustomTextFormField(
            keyboardType: TextInputType.number,
            onChanged: (val) {},
            hintText: AppString.confirmPassword,
            prefixIcon: Assets.resourceImagesAuthLoginPassword,
            isSuffixIcon: true,
            onTapEye: () {
              setState(() {
                isObscureConfirmPassword = !isObscureConfirmPassword;
              });
            },
            isObscure: isObscureConfirmPassword,
            validator: (value) {
              if (value?.isEmpty ?? true) {
                return AppString.pleaseEnterYourPassword;
              }
              return null;
            },
          ),
          const SizedBox(height: 19),
          const Text.rich(
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
            TextSpan(
              children: [
                TextSpan(text: "By clicking the"),
                TextSpan(
                  text: "Register",
                  style: TextStyle(color: Color(0xffFF4B26)),
                ),
                TextSpan(text: "button, you agree \nto the public offer"),
              ],
            ),
          ),
          const SizedBox(height: 38),
          CustomButtom(
            onTap: () {
              if (formkey.currentState!.validate()) {}
            },
            title: AppString.createAccount,
          ),
        ],
      ),
    );
  }
}
