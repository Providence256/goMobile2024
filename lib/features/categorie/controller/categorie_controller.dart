import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_mobile/common/providers/global_provider.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/categorie/model/categorie_model.dart';
import 'package:go_mobile/features/categorie/provider/categorie_provider.dart';
import 'package:go_mobile/features/categorie/repository/categorie_repository.dart';

class CategorieController {
  final WidgetRef ref;

  CategorieController({required this.ref});

  Future<void> createCategorie() async {
    var state = ref.watch(categorieNotifierProvider);
    final imageState = ref.watch(imageUploadProvider.notifier);
    final image = ref.watch(imageUploadProvider);

    String categorieName = state.categorieName;

    if (!imageState.isValid()) {
      toastInfo("Ajouter une image");
      LoaderScreen.stopLoading(ref.context);
      return;
    }

    LoaderScreen.openLoadingDialog(ref.context);
    if (state.categorieName.isEmpty || categorieName.isEmpty) {
      toastInfo("la designation est obligatoire");
      LoaderScreen.stopLoading(ref.context);
      return;
    }

    CategorieModel categorie = CategorieModel(
      id: '',
      categorieName: categorieName,
      categorieImage: '',
    );

    final repository = CategorieRepository();

    await repository.createCategorie(categorie, image);

    imageState.clearPhoto();
    categorieName = '';
    if (ref.context.mounted) Navigator.of(ref.context).pop();

    if (ref.context.mounted) LoaderScreen.stopLoading(ref.context);

    toastInfo(
      "Ajouter avec succes",
      backgroundColor: Colors.green,
    );
  }
}
