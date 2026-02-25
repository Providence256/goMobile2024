import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_mobile/common/utils/app_text.dart';

toastInfo(
  String msg, {
  Color backgroundColor = AppColors.primaryColor,
  Color textColor = Colors.white,
  ToastGravity gravity = ToastGravity.TOP,
}) {
  return Fluttertoast.showToast(
    msg: msg,
    toastLength: Toast.LENGTH_LONG,
    gravity: gravity,
    timeInSecForIosWeb: 2,
    backgroundColor: backgroundColor,
    textColor: textColor,
    fontSize: 15.sp,
  );
}

void showPopUpDialog(
  BuildContext context, {
  String text = "",
  VoidCallback? onPressed,
  IconData? icon,
}) {
  showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          icon: Icon(
            icon,
            size: 50.sp,
            color: AppColors.primaryColor,
          ),
          backgroundColor: Colors.white,
          title: text14Normal(
            text: text,
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
          actions: [
            SizedBox(
              width: 120.w,
              child: ElevatedButton(
                onPressed: onPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.withOpacity(0.3),
                  side: const BorderSide(
                    color: Colors.transparent,
                  ),
                ),
                child: text12Normal(
                  text: "OUI",
                  color: Colors.black,
                ),
              ),
            ),
            SizedBox(
              width: 120.w,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  side: const BorderSide(color: Colors.transparent),
                ),
                child: text12Normal(
                  text: "NON",
                  color: Colors.white,
                ),
              ),
            )
          ],
        );
      });
}
