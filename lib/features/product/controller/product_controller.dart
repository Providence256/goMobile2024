import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_mobile/common/providers/global_provider.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/product/models/product_model.dart';
import 'package:go_mobile/features/product/provider/product_provider.dart';
import 'package:go_mobile/features/product/repository/product_repository.dart';
import 'package:go_mobile/main.dart';
import 'package:image_picker/image_picker.dart';

enum Attribut {
  Stockage,
  Couleur,
}

class ProductController {
  WidgetRef ref;

  ProductController({
    required this.ref,
  });

  void addProduct(ProductModel product) async {
    var state = ref.watch(addProductNotifierProvider(product));
    final imagesState = ref.watch(multipleImageUploadProvider.notifier);
    final images = ref.watch(multipleImageUploadProvider);
    var variationState = ref.watch(productVariationProvider);
    var productAttributes = ref.watch(attributTypeProvider);

    String designation = state.designation;
    String description = state.description;
    String prix = state.price.toString();
    String reduction = state.reduction.toString();
    String categorie = state.categorie;
    String brand = state.brand;

    LoaderScreen.openLoadingDialog(ref.context);

    if (state.designation.isEmpty || designation.isEmpty) {
      toastInfo("le nom de l'article est obligatoire");
      LoaderScreen.stopLoading(ref.context);
      return;
    }

    if (state.description.isEmpty || description.isEmpty) {
      toastInfo("la description est obligatoire");
      LoaderScreen.stopLoading(ref.context);
      return;
    }

    if (prix.isEmpty || state.price == 0) {
      toastInfo("Ajouter le prix");
      LoaderScreen.stopLoading(ref.context);
      return;
    }

    if (reduction.isEmpty) {
      toastInfo("Ajouter reduction");
      LoaderScreen.stopLoading(ref.context);
      return;
    }

    if (state.categorie.isEmpty || categorie.isEmpty) {
      toastInfo("Ajouter une categorie");
      LoaderScreen.stopLoading(ref.context);
      return;
    }

    if (state.brand.isEmpty || brand.isEmpty) {
      toastInfo("Ajouter une marque");
      LoaderScreen.stopLoading(ref.context);
      return;
    }
    if (productAttributes.isEmpty) {
      if (state.stock == 0) {
        toastInfo("le stock est obligatoire");
        LoaderScreen.stopLoading(ref.context);
        return;
      }
    }

    String variationPrice;
    String variationStock;
    if (productAttributes.isNotEmpty) {
      for (var variation in variationState) {
        variationPrice = variation.price.toString();
        variationStock = variation.stock.toString();
        if (variationPrice.isEmpty || variation.price == 0) {
          toastInfo("Saisir le prix pour chaque variante");
          LoaderScreen.stopLoading(ref.context);
          return;
        }

        if (variationStock.isEmpty) {
          toastInfo("Saisir le stock pour chaque variante");
          LoaderScreen.stopLoading(ref.context);
          return;
        }
      }
    }

    if (!imagesState.isValid()) {
      toastInfo("Ajouter aumoins une image");
      LoaderScreen.stopLoading(ref.context);
      return;
    }

    ProductModel newProduct = ProductModel(
      id: product.id == 'new' ? '' : product.id,
      designation: designation,
      description: description,
      price: state.price,
      reduction: state.reduction,
      brand: brand,
      categorie: categorie,
      images: images.map((file) => (file as XFile).path).toList(),
      productAttributes: productAttributes,
      productVariations: variationState,
      stock: state.stock,
    );

    final repository = ProductRepository();

    if (product.id == 'new') {
      await repository.createProduct(newProduct);
    } else {
      await repository.editProduct(product.id, newProduct);
    }

    if (ref.context.mounted) {
      LoaderScreen.stopLoading(ref.context);
    }

    if (ref.context.mounted) {
      navKey.currentState?.pushNamedAndRemoveUntil(
        "/produits",
        ModalRoute.withName("/application"),
      );
    }

    imagesState.clearState();
    state = ProductModel(
      id: '',
      designation: '',
      description: '',
      price: 0,
      reduction: 0,
      brand: '',
      categorie: '',
      images: [],
      stock: 0,
    );

    variationState = [];
    productAttributes = [];

    toastInfo(
      product.id == 'new' ? "Ajouter avec succes" : "Mise a jour reussi",
      backgroundColor: product.id == 'new' ? Colors.green : Colors.orange,
    );
  }
}
