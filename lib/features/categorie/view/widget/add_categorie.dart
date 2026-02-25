import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/providers/global_provider.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:go_mobile/common/widgets/image_upload_border.dart';
import 'package:go_mobile/features/categorie/controller/categorie_controller.dart';
import 'package:go_mobile/features/categorie/provider/categorie_provider.dart';
import 'package:image_picker/image_picker.dart';

class AddCategorie extends ConsumerWidget {
  const AddCategorie({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    XFile? imagePicked = ref.watch(imageUploadProvider);
    final categorieProvider = ref.watch(categorieNotifierProvider);
    final controller = CategorieController(ref: ref);
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          text16Normal(
            text: "Ajouter Categorie",
          ),
          SizedBox(height: 20.h),
          ImageUploadBorder(
            width: 220.w,
            imagePath: imagePicked?.path,
            onTapUpload: () async {
              await ref.read(imageUploadProvider.notifier).selectPhoto();
            },
            onTapDelete: () {
              ref.read(imageUploadProvider.notifier).clearPhoto();
            },
          ),
          SizedBox(height: 15.h),
          TextField(
            decoration: const InputDecoration(
              labelText: "Designation",
            ),
            onChanged: (value) {
              ref
                  .read(categorieNotifierProvider.notifier)
                  .onCategorieNameChange(value);
            },
          ),
          SizedBox(height: 35.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                controller.createCategorie();
              },
              child: text16Normal(
                text: "Ajouter Categorie",
                color: Colors.white,
              ),
            ),
          )
        ],
      ),
    );
  }
}
