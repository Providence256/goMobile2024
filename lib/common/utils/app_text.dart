import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';

Widget text24Normal({
  String text = "",
  FontWeight fontWeight = FontWeight.normal,
  Color color = AppColors.secondaryColor,
  TextAlign textAlign = TextAlign.left,
}) {
  return Text(
    text,
    style: TextStyle(fontSize: 24.sp, fontWeight: fontWeight, color: color),
    textAlign: textAlign,
  );
}

Widget text16Normal({
  String text = "",
  FontWeight fontWeight = FontWeight.normal,
  Color color = AppColors.secondaryColor,
  TextAlign textAlign = TextAlign.left,
}) {
  return Text(
    text,
    style: TextStyle(fontSize: 16.sp, fontWeight: fontWeight, color: color),
    textAlign: textAlign,
  );
}

Widget text14Normal({
  String text = "",
  FontWeight fontWeight = FontWeight.normal,
  Color color = AppColors.secondaryColor,
  TextAlign textAlign = TextAlign.left,
  TextOverflow? overFlow,
  int maxLines = 1,
}) {
  return Text(
    text,
    style: TextStyle(fontSize: 14.sp, fontWeight: fontWeight, color: color),
    textAlign: textAlign,
    overflow: overFlow,
    maxLines: maxLines,
  );
}

Widget text13Normal({
  String text = "",
  FontWeight fontWeight = FontWeight.normal,
  Color color = AppColors.secondaryColor,
  TextAlign textAlign = TextAlign.left,
}) {
  return Text(
    text,
    style: TextStyle(fontSize: 13.sp, fontWeight: fontWeight, color: color),
    textAlign: textAlign,
  );
}

Widget text12Normal({
  String text = "",
  FontWeight fontWeight = FontWeight.normal,
  Color color = AppColors.secondaryColor,
  TextAlign textAlign = TextAlign.left,
}) {
  return Text(
    text,
    style: TextStyle(fontSize: 12.sp, fontWeight: fontWeight, color: color),
    textAlign: textAlign,
  );
}

Widget text11Normal({
  String text = "",
  FontWeight fontWeight = FontWeight.normal,
  Color color = AppColors.secondaryColor,
  TextAlign textAlign = TextAlign.left,
}) {
  return Text(
    text,
    style: TextStyle(fontSize: 11.sp, fontWeight: fontWeight, color: color),
    textAlign: textAlign,
  );
}

Widget text10Normal({
  String text = "",
  FontWeight fontWeight = FontWeight.normal,
  Color color = AppColors.secondaryColor,
  TextAlign textAlign = TextAlign.left,
}) {
  return Text(
    text,
    style: TextStyle(fontSize: 10.sp, fontWeight: fontWeight, color: color),
    textAlign: textAlign,
  );
}
