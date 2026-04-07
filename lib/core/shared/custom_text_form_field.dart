import 'package:e_commerce/core/constant/assets.dart';
import 'package:e_commerce/core/constant/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.onChanged,
    required this.hintText,
    required this.prefixIcon,
    this.isSuffixIcon = false,
    required this.validator,
    this.keyboardType,
    this.onTapEye,
    this.isObscure = false,
  });
  final void Function(String)? onChanged;
  final String hintText;
  final String prefixIcon;
  final bool isSuffixIcon;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;
  final VoidCallback? onTapEye;
  final bool isObscure;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isObscure,

      keyboardType: keyboardType,
      validator: validator,
      decoration: customOutlineInputBorder(
        hintText: hintText,
        prefixIcon: prefixIcon,
        isSuffixIcon: isSuffixIcon,
        onTapEye: onTapEye,
      ),
      onChanged: onChanged,
    );
  }

  InputDecoration customOutlineInputBorder({
    required String hintText,
    required String prefixIcon,
    bool isSuffixIcon = false,
    required VoidCallback? onTapEye,
  }) {
    return InputDecoration(
      prefixIcon: SvgPicture.asset(
        prefixIcon,
        width: 20,
        height: 20,
        colorFilter: const ColorFilter.mode(Colors.black, BlendMode.srcIn),
      ),
      prefixIconConstraints: const BoxConstraints(minHeight: 28, minWidth: 40),
      fillColor: const Color(0xfff3f3f3),
      hintText: hintText,
      filled: true,
      focusedBorder: inputBorder(),

      suffixIcon: isSuffixIcon
          ? GestureDetector(
              onTap: onTapEye,
              child: isObscure
                  ? const Icon(Icons.visibility_off)
                  : SvgPicture.asset(Assets.resourceImagesAuthLoginEye),
            )
          : const SizedBox(),
      suffixIconConstraints: const BoxConstraints(minHeight: 28, minWidth: 40),
      hintStyle: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        fontFamily: montserratFont,
      ),
      border: inputBorder(),
    );
  }

  OutlineInputBorder inputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: Color(0xffa8a8a9)),
    );
  }
}
