import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/brand/models/brand_model.dart';
import 'package:image_picker/image_picker.dart';

class BrandRepository {
  Future<void> createBrand(BrandModel brand, XFile? imageFile) async {
    try {
      var brandDoc = await _brand.doc(brand.brandName).get();

      if (brandDoc.exists) {
        toastInfo("Cette marque existe deja");
      }

      //Upload image
      String? imageUrl;
      if (imageFile != null) {
        imageUrl = await _uploadBrandImage(imageFile);
      }
      String documentId = brand.id.isEmpty ? _brand.doc().id : brand.id;

      final newBrand = BrandModel(
        id: documentId,
        brandName: brand.brandName,
        brandImage: imageUrl ?? '',
      );

      return _brand.doc(documentId).set(newBrand.toMap());
    } on FirebaseException catch (e) {
      throw e.message.toString();
    } catch (e) {
      e.toString();
    }
  }

  Stream<List<BrandModel>> getAllBrands() {
    return _brand.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return BrandModel.fromMap(doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }

  Future<BrandModel> getBrandById(String uid) async {
    try {
      final snapshot = await _brand.doc(uid).get();
      return BrandModel.fromMap(snapshot.data() as Map<String, dynamic>);
    } catch (e) {
      throw e.toString();
    }
  }

  Future<String> _uploadBrandImage(XFile imageFile) async {
    final ref =
        FirebaseStorage.instance.ref().child('brand').child(imageFile.name);
    await ref.putFile(File(imageFile.path));

    return await ref.getDownloadURL();
  }

  CollectionReference get _brand =>
      FirebaseFirestore.instance.collection("brands");
}
