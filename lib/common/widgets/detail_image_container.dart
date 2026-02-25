import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/widgets/curved_widget.dart';
import 'package:go_mobile/common/widgets/detail_app_bar.dart';
import 'package:go_mobile/common/widgets/shop_logo.dart';

class DetailImageContainer extends StatelessWidget {
  const DetailImageContainer({
    super.key,
    required this.imageUrl,
    required this.onPressed,
  });
  final String imageUrl;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return CurvedEdgetWidget(
      child: Container(
        color: AppColors.lightColor,
        child: Stack(
          children: [
            SizedBox(
              height: 375.h,
              child: Center(
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  imageBuilder: (context, imageProvider) => Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: imageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  placeholder: (context, url) => SizedBox(
                    width: 80.w,
                    height: 375.h,
                    child: ShopLogo(
                      imageHeight: 375.h,
                      textSize: 10.sp,
                    ),
                  ),
                  errorWidget: (context, url, error) => Text("error is $error"),
                ),
              ),
            ),
            GAppBar(
              onPressed: onPressed,
            ),
          ],
        ),
      ),
    );
  }
}
