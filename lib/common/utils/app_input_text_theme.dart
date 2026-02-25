import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';

class GInputTextFieldTheme {
  GInputTextFieldTheme._();

  static InputDecorationTheme lightInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 2,
    prefixIconColor: AppColors.secondaryColor,
    suffixIconColor: AppColors.secondaryColor,
    contentPadding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 10.w),
    labelStyle: const TextStyle().copyWith(
      fontSize: 14.sp,
      color: AppColors.secondaryColor,
    ),
    hintStyle: const TextStyle().copyWith(
      fontSize: 14.sp,
      color: AppColors.secondaryColor,
    ),
    errorStyle: const TextStyle().copyWith(fontStyle: FontStyle.normal),
    floatingLabelStyle: const TextStyle().copyWith(
      color: AppColors.primaryColor,
    ),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(10.r),
      borderSide: const BorderSide(width: 0.5, color: AppColors.secondaryColor),
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(10.r),
      borderSide: const BorderSide(width: 0.5, color: AppColors.secondaryText),
    ),
    focusedBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(10.r),
      borderSide: const BorderSide(width: 0.5, color: AppColors.secondaryColor),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(10.r),
      borderSide: const BorderSide(width: 0.5, color: AppColors.primaryColor),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(10.r),
      borderSide: const BorderSide(width: 0.5, color: Colors.orange),
    ),
  );
}
