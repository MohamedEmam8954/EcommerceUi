import 'package:e_commerce/core/constant/app_string.dart';
import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/core/shared/custom_buttom.dart';
import 'package:e_commerce/core/shared/custom_text_form_field.dart';
import 'package:e_commerce/features/auth/presentation/view/widgets/auth_text_header.dart';
import 'package:flutter/material.dart';

class ForgetPasswordView extends StatelessWidget {
  const ForgetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 29),
        child: SafeArea(
          child: Column(
            children: [
              AuthTextHeader(text: AppString.forgotPassword),
              SizedBox(height: 32),
              ForgetPasswordTextFormField(),
            ],
          ),
        ),
      ),
    );
  }
}

class ForgetPasswordTextFormField extends StatefulWidget {
  const ForgetPasswordTextFormField({super.key});

  @override
  State<ForgetPasswordTextFormField> createState() =>
      _ForgetPasswordTextFormFieldState();
}

class _ForgetPasswordTextFormFieldState
    extends State<ForgetPasswordTextFormField> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          CustomTextFormField(
            onChanged: (val) {},
            hintText: "Enter your email address",
            prefixIcon: Assets.resourceImagesAuthLoginMail,
            validator: (value) {
              if (value?.isEmpty ?? true) {
                return "Please enter your email address";
              }
              return null;
            },
          ),
          const SizedBox(height: 26),
          const Text(
            "* We will send you a message to set or reset your new password",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 26),
          CustomButtom(
            onTap: () {
              if (formKey.currentState!.validate()) {}
            },
            title: "Submit",
          ),
        ],
      ),
    );
  }
}
