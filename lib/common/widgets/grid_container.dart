import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/widgets/shop_logo.dart';

class GridContainer extends StatelessWidget {
  const GridContainer({
    super.key,
    required this.image,
    required this.title,
    this.onTap,
  });

  final String image;
  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 180.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.w),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              spreadRadius: 1,
              blurRadius: 4,
              color: Colors.grey.withOpacity(0.3),
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: CachedNetworkImage(
                imageUrl: image,
                imageBuilder: (context, imageProvider) => ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(16.w),
                  ),
                  child: Container(
                    height: 165.h,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: imageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                placeholder: (context, url) => SizedBox(
                  width: double.infinity,
                  height: 165.h,
                  child: Center(
                    child: ShopLogo(
                      imageHeight: 50.h,
                      textSize: 16.sp,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  height: 165.h,
                  alignment: Alignment.center,
                  child: const Icon(Icons.error, color: Colors.red),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(16.w),
                ),
                color: AppColors.secondaryColor.withOpacity(0.9),
              ),
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow
                    .ellipsis, // Prevents overflow and keeps it clean
              ),
            ),
          ],
        ),
      ),
    );
  }
}
