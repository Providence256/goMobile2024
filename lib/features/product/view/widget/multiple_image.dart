import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/providers/global_provider.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_image_string.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:image_picker/image_picker.dart';

class MultipleImage extends ConsumerWidget {
  const MultipleImage({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<XFile?> imagesPicked = ref.watch(multipleImageUploadProvider);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              ref.read(multipleImageUploadProvider.notifier).selectPhotos();
            },
            child: Container(
              width: 110.w,
              height: 110.h,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: AppColors.primaryColor,
                ),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: const Icon(
                Iconsax.camera_copy,
                color: AppColors.primaryColor,
                size: 40,
              ),
            ),
          ),
          imagesPicked.isNotEmpty
              ? Container(
                  margin: EdgeInsets.only(left: 10.w),
                  height: 110.h,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: imagesPicked.length,
                    itemBuilder: (context, index) {
                      late ImageProvider imageProvider;

                      if (imagesPicked[index]!.path.startsWith("http")) {
                        imageProvider = NetworkImage(imagesPicked[index]!.path);
                      } else {
                        imageProvider =
                            FileImage(File(imagesPicked[index]!.path));
                      }
                      return Stack(
                        children: [
                          Container(
                            width: 110.w,
                            height: 110.h,
                            margin: const EdgeInsets.only(right: 10),
                            decoration: BoxDecoration(
                              border: Border.all(
                                width: 1,
                                color: AppColors.primaryColor.withOpacity(0.7),
                              ),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: ClipRRect(
                                borderRadius: BorderRadius.circular(10.r),
                                child: FadeInImage(
                                  fit: BoxFit.cover,
                                  image: imageProvider,
                                  placeholder:
                                      const AssetImage(AppImageString.appLogo),
                                )),
                          ),
                          Positioned(
                            right: 15,
                            top: 8,
                            child: GestureDetector(
                              onTap: () {
                                ref
                                    .read(multipleImageUploadProvider.notifier)
                                    .removePhoto(index);
                              },
                              child: Center(
                                child: Icon(
                                  Iconsax.trash,
                                  color: AppColors.primaryColor,
                                  size: 25.sp,
                                ),
                              ),
                            ),
                          )
                        ],
                      );
                    },
                  ),
                )
              : Container()
        ],
      ),
    );
  }
}
