// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_mobile/features/product/models/product_variation_model.dart';
import 'package:go_mobile/features/product/repository/product_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:go_mobile/common/utils/helper_function.dart';
import 'package:go_mobile/features/product/controller/product_controller.dart';
import 'package:go_mobile/features/product/models/product_model.dart';

part 'product_provider.g.dart';

@riverpod
class AttributType extends _$AttributType {
  @override
  List<ProductAttributes> build() {
    return [];
  }

  void toggleAttribute(Attribut attribut) {
    //check if the attribute already exist
    var index = state.indexWhere((attr) => attr.name == attribut.name);

    if (index != -1) {
      state = List.from(state)..removeAt(index);
    } else {
      //Get current storages and colors
      final storages = ref.read(storageNotifierProvider);
      final colors = ref
          .read(colorNotifierProvider)
          .map((color) => GHelperFunction.getColorName(color))
          .toList();

      var newAttribut = ProductAttributes(name: attribut.name, values: []);

      if (attribut.name == Attribut.Stockage.name) {
        newAttribut = ProductAttributes(name: attribut.name, values: storages);
      }
      if (attribut.name == Attribut.Couleur.name) {
        newAttribut = ProductAttributes(name: attribut.name, values: colors);
      }

      state = List.from(state)..add(newAttribut);
    }
  }

  void updateAttribute(Attribut attribut, List<String> values) {
    var index = state.indexWhere((attr) => attr.name == attribut.name);

    if (index != -1) {
      state = List.from(state)
        ..[index] = ProductAttributes(name: attribut.name, values: values);
    } else {
      var newAttribut = ProductAttributes(name: attribut.name, values: values);
      state = List.from(state)..add(newAttribut);
    }
  }

  void setAttributes(List<ProductAttributes> attributes) {
    state = attributes;
    ref.watch(storageNotifierProvider.notifier).setStorage(attributes);
    ref.watch(colorNotifierProvider.notifier).setColors(attributes);
  }
}

@riverpod
class StorageNotifier extends _$StorageNotifier {
  @override
  List<String> build() {
    return [];
  }

  void addStorage(String value) {
    final attributTypeNotifier = ref.read(attributTypeProvider.notifier);
    state = [...state, value];

    attributTypeNotifier.updateAttribute(Attribut.Stockage, state);
  }

  void removeStorage(String value) {
    final attributTypeNotifier = ref.read(attributTypeProvider.notifier);
    state = state.where((storage) => storage != value).toList();
    attributTypeNotifier.updateAttribute(Attribut.Stockage, state);
  }

  void setStorage(List<ProductAttributes> attributes) {
    if (attributes.isNotEmpty) {
      var storageAttributes = attributes.firstWhere(
        (attr) => attr.name == Attribut.Stockage.name,
        orElse: () => ProductAttributes(
          name: Attribut.Stockage.name,
          values: [],
        ),
      );

      if (storageAttributes.values != null) {
        state = storageAttributes.values!;
      }
    }
    return;
  }
}

@riverpod
class ColorNotifier extends _$ColorNotifier {
  @override
  List<Color> build() {
    return [];
  }

  void toggleSelection(Color value) {
    final attributTypeNotifier = ref.read(attributTypeProvider.notifier);
    if (state.contains(value)) {
      state = List.from((state)..remove(value));
    } else {
      state = List.from((state)..add(value));
    }

    List<String> color =
        state.map((color) => GHelperFunction.getColorName(color)).toList();
    attributTypeNotifier.updateAttribute(Attribut.Couleur, color);
  }

  void setColors(List<ProductAttributes> attributes) {
    if (attributes.isNotEmpty) {
      var colorsAttributes = attributes.firstWhere(
        (attr) => attr.name == Attribut.Couleur.name,
        orElse: () => ProductAttributes(
          name: Attribut.Couleur.name,
          values: [],
        ),
      );

      if (colorsAttributes.values != null) {
        state = colorsAttributes.values!
            .map((color) => GHelperFunction.getSingleColor(color)!)
            .toList();
      }
    } else {
      return;
    }
  }
}

@riverpod
class ProductVariation extends _$ProductVariation {
  @override
  List<ProductVariationModel> build() {
    final productAttributes = ref.watch(attributTypeProvider);
    List<ProductVariationModel> variations = [];

    if (productAttributes.isEmpty) {
      return [];
    }

    variations = generateVariations(productAttributes, variations);

    return variations;
  }

  List<ProductVariationModel> generateVariations(
    List<ProductAttributes> attributesList,
    List<ProductVariationModel> existingVariations,
  ) {
    List<ProductVariationModel> results = [];
    void combineAttributes(Map<String, String> currentCombination, int index) {
      if (index == attributesList.length) {
        ProductVariationModel? existingVariation =
            existingVariations.firstWhere(
          (variation) =>
              mapEquals(variation.attributesValues, currentCombination),
          orElse: () => ProductVariationModel(
            price: 0,
            stock: 0,
            attributesValues: Map.from(currentCombination),
          ),
        );

        results.add(
          ProductVariationModel(
            price: existingVariation.price,
            stock: existingVariation.stock,
            attributesValues: Map.from(currentCombination),
          ),
        );

        return;
      }

      ProductAttributes currentAttribute = attributesList[index];
      String? attributeName = currentAttribute.name;
      List<String>? attributeValues = currentAttribute.values;

      if (attributeName != null && attributeValues != null) {
        for (var value in attributeValues) {
          currentCombination[attributeName] = value;
          combineAttributes(currentCombination, index + 1);
        }
      }
    }

    combineAttributes({}, 0);

    return results;
  }

  void onPriceChange(int index, double value) {
    state[index] = state[index].copyWith(price: value);
  }

  void onStockChange(int index, int value) {
    state[index] = state[index].copyWith(stock: value);
  }

  void setVariations(List<ProductVariationModel> variations) {
    state = variations;
  }
}

@riverpod
class AddProductNotifier extends _$AddProductNotifier {
  @override
  ProductModel build(ProductModel product) {
    return ProductModel(
      id: product.id,
      designation: product.designation,
      description: product.description,
      price: product.price,
      reduction: product.reduction,
      brand: product.brand,
      categorie: product.categorie,
      images: product.images,
      stock: product.stock,
      productAttributes: product.productAttributes,
      productVariations: product.productVariations,
    );
  }

  void onDesignationChange(String designation) {
    state = state.copyWith(designation: designation);
  }

  void onDesCriptionChange(String description) {
    state = state.copyWith(description: description);
  }

  void onPriceChange(double price) {
    state = state.copyWith(price: price);
  }

  void onReductionChange(double reduction) {
    state = state.copyWith(reduction: reduction);
  }

  void onCategorieChange(String categorie) {
    state = state.copyWith(categorie: categorie);
  }

  void onBrandChange(String brand) {
    state = state.copyWith(brand: brand);
  }

  void onStockChange(int stock) {
    state = state.copyWith(stock: stock);
  }
}

@riverpod
Stream<List<ProductModel>> productListController(ProductListControllerRef ref) {
  final repository = ProductRepository();

  final response = repository.getAllProducts();
  return response;
}

@riverpod
Future<ProductModel> getProductById(GetProductByIdRef ref, String productId) {
  final repository = ProductRepository();
  final response = repository.getProductById(productId);

  return response;
}

@riverpod
Future<List<ProductModel>> getProductListByCategory(
    GetProductListByCategoryRef ref, String categorieName) {
  final repository = ProductRepository();
  final response = repository.getProductCategory(categorieName);

  return response;
}

@riverpod
Future<List<ProductModel>> getProductListByBrand(
    GetProductListByBrandRef ref, String brandName) {
  final repository = ProductRepository();
  final response = repository.getProductBrand(brandName);

  return response;
}
