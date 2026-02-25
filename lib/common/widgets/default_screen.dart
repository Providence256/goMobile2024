import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_text.dart';

class DefaultScreen extends StatelessWidget {
  const DefaultScreen({
    super.key,
    required this.imageUrl,
    required this.textMessage,
  });

  final String imageUrl;
  final String textMessage;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 180.h),
          Image(
            height: 180.h,
            image: AssetImage(imageUrl),
            fit: BoxFit.cover,
          ),
          SizedBox(height: 15.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: text16Normal(
              text: textMessage,
              textAlign: TextAlign.center,
              color: AppColors.primaryColor,
            ),
          )
        ],
      ),
    );
  }
}
