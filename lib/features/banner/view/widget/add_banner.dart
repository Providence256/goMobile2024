import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/providers/global_provider.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_mobile/common/widgets/image_upload_border.dart';
import 'package:go_mobile/features/banner/controller/banner_controller.dart';
import 'package:image_picker/image_picker.dart';

class AddBanner extends ConsumerWidget {
  const AddBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    XFile? imagePicked = ref.watch(imageUploadProvider);
    final controller = BannerController();
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          text16Normal(text: "Ajouter bannière"),
          SizedBox(height: 50.h),
          ImageUploadBorder(
            imagePath: imagePicked?.path,
            onTapUpload: () async {
              await ref.read(imageUploadProvider.notifier).selectPhoto();
            },
            onTapDelete: () {
              ref.read(imageUploadProvider.notifier).clearPhoto();
            },
          ),
          SizedBox(height: 60.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                controller.uploadBanner(ref);
              },
              child: text14Normal(
                text: "Ajouter",
                color: Colors.white,
              ),
            ),
          )
        ],
      ),
    );
  }
}
