import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:go_mobile/common/widgets/shop_logo.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class ProductContainer extends StatelessWidget {
  const ProductContainer({
    super.key,
    required this.imageUrl,
    required this.text,
    required this.price,
    this.onEditProduct,
    this.onDelete,
    this.onTap,
  });

  final String imageUrl;
  final String text;
  final String price;
  final VoidCallback? onEditProduct;
  final VoidCallback? onDelete;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 100.h,
        margin: const EdgeInsets.only(
          left: 13,
          right: 13,
          top: 13,
        ),
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.r),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              spreadRadius: 1,
              blurRadius: 2,
              color: AppColors.secondaryColor.withOpacity(0.3),
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CachedNetworkImage(
                  imageUrl: imageUrl,
                  imageBuilder: (context, imageProvider) => ClipRRect(
                    borderRadius: BorderRadius.circular(10.r),
                    child: Container(
                      height: 80.h,
                      width: 80.w,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  placeholder: (context, url) => SizedBox(
                    width: 80.w,
                    height: 80.h,
                    child: ShopLogo(
                      imageHeight: 30.h,
                      textSize: 10.sp,
                    ),
                  ),
                  errorWidget: (context, url, error) => Text("error is $error"),
                ),
                SizedBox(width: 10.w),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 150.w,
                      child: text14Normal(
                        text: text,
                        fontWeight: FontWeight.bold,
                        overFlow: TextOverflow.ellipsis,
                      ),
                    ),
                    text13Normal(
                      text: "\$ $price",
                      color: AppColors.primaryColor,
                    )
                  ],
                ),
              ],
            ),
            Row(
              children: [
                IconButton(
                  onPressed: onEditProduct,
                  icon: Icon(
                    Icons.edit,
                    color: AppColors.secondaryColor,
                    size: 22.sp,
                  ),
                ),
                IconButton(
                  onPressed: onDelete,
                  icon: Icon(
                    Iconsax.trash_copy,
                    color: AppColors.primaryColor,
                    size: 22.sp,
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
