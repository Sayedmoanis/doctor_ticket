import 'package:doctor_ticket/core/theming/colors.dart';
import 'package:doctor_ticket/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextFormField extends StatelessWidget {
  final EdgeInsetsGeometry? contentPadding;
  final Widget? suffixIcon;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final TextStyle? hintStyle;
  final String? hintText;
  final bool? isobscureText;
  final Color? backgroundColor;
  final TextEditingController? controller;
  final Function(String)? validator;
  const AppTextFormField({
    super.key,
    this.contentPadding,
    this.suffixIcon,
    this.enabledBorder,
    this.focusedBorder,
    this.hintStyle,
    this.hintText,
    this.isobscureText,
    this.backgroundColor,
    this.controller,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        isDense: true,
        contentPadding:
            contentPadding ??
            EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
        focusedBorder:
            focusedBorder ??
            OutlineInputBorder(
              borderSide: BorderSide(color: ColorManager.mainBlue, width: 1.3),
              borderRadius: BorderRadius.circular(16),
            ),

        enabledBorder:
            enabledBorder ??
            OutlineInputBorder(
              borderSide: BorderSide(color: ColorManager.lightGray, width: 1.3),
              borderRadius: BorderRadius.circular(16),
            ),

        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 1.3),
          borderRadius: BorderRadius.circular(16),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 1.3),
          borderRadius: BorderRadius.circular(16),
        ),
        hintStyle: hintStyle ?? TextStyles.font14LightGrayRegular,
        hintText: hintText,
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: backgroundColor ?? ColorManager.moreLightGray,
      ),
      obscureText: isobscureText ?? false,
      style: TextStyles.font14DarkBlueMedium,
      validator: (value) {
        return validator!(value!);
      },
    );
  }
}
