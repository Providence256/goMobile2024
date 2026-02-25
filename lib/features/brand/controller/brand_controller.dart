import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_mobile/common/providers/global_provider.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/brand/models/brand_model.dart';
import 'package:go_mobile/features/brand/provider/brand_provider.dart';
import 'package:go_mobile/features/brand/repository/brand_repository.dart';

class BrandController {
  final WidgetRef ref;

  BrandController({required this.ref});

  Future<void> addbrand() async {
    var state = ref.watch(brandNotifierProvider);
    final imageState = ref.watch(imageUploadProvider.notifier);
    final image = ref.watch(imageUploadProvider);

    String brandName = state.brandName;

    LoaderScreen.openLoadingDialog(ref.context);

    if (!imageState.isValid()) {
      toastInfo("Ajouter une image");
      LoaderScreen.stopLoading(ref.context);
      return;
    }

    if (state.brandName.isEmpty || brandName.isEmpty) {
      toastInfo("la designation est obligatoire");
      LoaderScreen.stopLoading(ref.context);
      return;
    }

    BrandModel brand = BrandModel(id: '', brandName: brandName, brandImage: '');

    final repository = BrandRepository();

    await repository.createBrand(brand, image);

    imageState.clearPhoto();
    brandName = '';
    if (ref.context.mounted) Navigator.of(ref.context).pop();

    if (ref.context.mounted) LoaderScreen.stopLoading(ref.context);

    toastInfo(
      "Ajouter avec succes",
      backgroundColor: Colors.green,
    );
  }
}
