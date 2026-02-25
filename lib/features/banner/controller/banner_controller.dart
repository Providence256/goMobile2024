import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_mobile/common/providers/global_provider.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/banner/repository/banner_repo.dart';

class BannerController {
  Future<void> uploadBanner(WidgetRef ref) async {
    final imageState = ref.watch(imageUploadProvider.notifier);
    final imageFile = ref.watch(imageUploadProvider);

    LoaderScreen.openLoadingDialog(ref.context);
    if (!imageState.isValid()) {
      toastInfo("Ajouter une image");
      return;
    }

    final repository = BannerRepo();

    await repository.uploadBanner(imageFile);

    ref.read(imageUploadProvider.notifier).clearPhoto();

    if (ref.context.mounted) Navigator.of(ref.context).pop();

    if (ref.context.mounted) LoaderScreen.stopLoading(ref.context);

    toastInfo(
      "Ajouter avec succes",
      backgroundColor: Colors.green,
    );
  }
}
