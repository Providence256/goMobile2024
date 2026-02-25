import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_image_string.dart';

class ShopLogo extends StatelessWidget {
  const ShopLogo({super.key, this.imageHeight = 80, this.textSize = 24});

  final double imageHeight;
  final double textSize;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image(
          height: imageHeight.h,
          image: const AssetImage(AppImageString.appLogo),
        ),
        Text(
          "MOBILE",
          style: TextStyle(
            fontSize: textSize.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.secondaryColor,
          ),
        )
      ],
    );
  }
}
