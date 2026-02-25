import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/product/models/product_model.dart';
import 'package:go_mobile/features/product/models/product_variation_model.dart';

class ProductRepository {
  Future<void> createProduct(ProductModel product) async {
    try {
      var productDoc = await _product.doc(product.designation).get();

      if (productDoc.exists) {
        toastInfo("Cet article existe deja");
        return;
      }

      //add product attributes if exist
      List<ProductAttributes> listAttributs = [];
      if (product.productAttributes != null &&
          product.productAttributes!.isNotEmpty) {
        for (var attribut in product.productAttributes!) {
          ProductAttributes newAttribut = ProductAttributes(
            name: attribut.name,
            values: attribut.values,
          );

          listAttributs.add(newAttribut);
        }
      }

      List<ProductVariationModel> productVariations = [];
      if (product.productVariations != null &&
          product.productVariations!.isNotEmpty) {
        for (var variation in product.productVariations!) {
          ProductVariationModel newVariations = ProductVariationModel(
            price: variation.price,
            stock: variation.stock,
            attributesValues: variation.attributesValues,
          );

          productVariations.add(newVariations);
        }
      }

      List<String> imageUrls = [];
      for (var image in product.images) {
        String imageUrl = await _uploadProductImage(image);

        imageUrls.add(imageUrl);
      }

      String documentId = product.id.isEmpty ? _product.doc().id : product.id;

      ProductModel newProduct = ProductModel(
        id: documentId,
        designation: product.designation,
        description: product.description,
        price: product.price,
        reduction: product.reduction,
        brand: product.brand,
        categorie: product.categorie,
        images: imageUrls,
        productAttributes: listAttributs,
        productVariations: productVariations,
        stock: product.stock,
      );

      return _product.doc(documentId).set(newProduct.toMap());
    } on FirebaseException catch (e) {
      throw e.message!;
    } catch (e) {
      throw e.toString();
    }
  }

  Stream<List<ProductModel>> getAllProducts() {
    return _product.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return ProductModel.fromMap(doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }

  Future<ProductModel> getProductById(String productId) async {
    final snapshot = await _product.doc(productId).get();
    return ProductModel.fromMap(snapshot.data() as Map<String, dynamic>);
  }

  Future<bool> editProduct(String productId, ProductModel product) async {
    try {
      //add product attributes if exist
      List<ProductAttributes> listAttributs = [];
      if (product.productAttributes != null &&
          product.productAttributes!.isNotEmpty) {
        for (var attribut in product.productAttributes!) {
          ProductAttributes newAttribut = ProductAttributes(
            name: attribut.name,
            values: attribut.values,
          );

          listAttributs.add(newAttribut);
        }
      }

      List<ProductVariationModel> productVariations = [];
      if (product.productVariations != null &&
          product.productVariations!.isNotEmpty) {
        for (var variation in product.productVariations!) {
          ProductVariationModel newVariations = ProductVariationModel(
            price: variation.price,
            stock: variation.stock,
            attributesValues: variation.attributesValues,
          );

          productVariations.add(newVariations);
        }
      }
      List<String> imageUrls = [];
      for (var image in product.images) {
        if (_firebaseImageUrl(image)) {
          imageUrls.add(image);
        } else {
          String imageUrl = await _uploadProductImage(image);
          imageUrls.add(imageUrl);
        }
      }

      String documentId = product.id.isEmpty ? _product.doc().id : product.id;

      ProductModel newProduct = ProductModel(
        id: documentId,
        designation: product.designation,
        description: product.description,
        price: product.price,
        reduction: product.reduction,
        brand: product.brand,
        categorie: product.categorie,
        images: imageUrls,
        productAttributes: listAttributs,
        productVariations: productVariations,
        stock: product.stock,
      );
      await _product.doc(productId).update(newProduct.toMap());

      return true;
    } catch (e) {
      throw e.toString();
    }
  }

  Future<void> deleteProduct(String productId) async {
    _product.doc(productId).delete();
  }

  Future<List<ProductModel>> getProductCategory(String categorieName) async {
    try {
      final snapShot =
          await _product.where('categorie', isEqualTo: categorieName).get();
      final result = snapShot.docs
          .map((e) => ProductModel.fromMap(e.data() as Map<String, dynamic>))
          .toList();

      return result;
    } catch (e) {
      throw e.toString();
    }
  }

  Future<List<ProductModel>> getProductBrand(String brandName) async {
    try {
      final snapShot =
          await _product.where('brand', isEqualTo: brandName).get();
      final result = snapShot.docs
          .map((e) => ProductModel.fromMap(e.data() as Map<String, dynamic>))
          .toList();

      return result;
    } catch (e) {
      throw e.toString();
    }
  }

  bool _firebaseImageUrl(String imageUrl) {
    return imageUrl.startsWith("http");
  }

  Future<String> _uploadProductImage(String imageUrl) async {
    final ref = FirebaseStorage.instance.ref().child('product').child(imageUrl);
    await ref.putFile(File(imageUrl));

    return await ref.getDownloadURL();
  }

  CollectionReference get _product =>
      FirebaseFirestore.instance.collection("products");
}
