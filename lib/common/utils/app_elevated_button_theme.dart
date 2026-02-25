import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';

class GElevatedButtonTheme {
  GElevatedButtonTheme._();

  static final lightElevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: Colors.white,
      backgroundColor: AppColors.primaryColor,
      disabledBackgroundColor: AppColors.primaryColor.withOpacity(0.5),
      disabledForegroundColor: AppColors.secondaryText,
      side: const BorderSide(color: AppColors.primaryColor),
      padding: EdgeInsets.symmetric(vertical: 14.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(7.r),
      ),
      textStyle: TextStyle(
        fontSize: 18.sp,
        color: Colors.white,
      ),
    ),
  );
}
