import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class ImageUploadBorder extends StatelessWidget {
  const ImageUploadBorder({
    super.key,
    this.imagePath,
    this.onTapUpload,
    this.onTapDelete,
    this.height = 175,
    this.width = double.infinity,
  });

  final String? imagePath;
  final VoidCallback? onTapUpload;
  final VoidCallback? onTapDelete;
  final double height;
  final double width;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        DottedBorder(
          color: Colors.grey,
          borderType: BorderType.RRect,
          radius: const Radius.circular(10),
          dashPattern: const [4, 4],
          strokeCap: StrokeCap.round,
          child: Container(
            width: width,
            height: height.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
            ),
            child: imagePath != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.file(
                      File(imagePath!),
                      fit: BoxFit.cover,
                    ),
                  )
                : Image.asset(
                    "assets/icons/default.png",
                    color: AppColors.secondaryColor,
                  ),
          ),
        ),
        Positioned(
          right: 10,
          bottom: 10,
          child: GestureDetector(
            onTap: onTapUpload,
            child: CircleAvatar(
              backgroundColor: AppColors.primaryColor.withOpacity(0.7),
              child: const Icon(
                Icons.photo,
                color: Colors.white,
              ),
            ),
          ),
        ),
        imagePath == null
            ? const SizedBox.shrink()
            : Positioned(
                left: 10,
                bottom: 10,
                child: GestureDetector(
                  onTap: onTapDelete,
                  child: CircleAvatar(
                    backgroundColor: AppColors.primaryColor.withOpacity(0.7),
                    child: const Icon(
                      Iconsax.trash_copy,
                      color: Colors.white,
                    ),
                  ),
                ),
              )
      ],
    );
  }
}
