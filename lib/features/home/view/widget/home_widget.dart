import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/widgets/shop_logo.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

AppBar homeAppBar() {
  return AppBar(
    automaticallyImplyLeading: false,
    bottom: PreferredSize(
      preferredSize: Size.fromHeight(10.h),
      child: Container(
        color: Colors.white,
      ),
    ),
    title: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(),
        ShopLogo(
          imageHeight: 50.h,
          textSize: 22.sp,
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(
            Iconsax.notification_copy,
            size: 28.sp,
          ),
        )
      ],
    ),
  );
}
