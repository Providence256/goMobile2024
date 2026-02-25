import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/categorie/model/categorie_model.dart';
import 'package:image_picker/image_picker.dart';

class CategorieRepository {
  Future<void> createCategorie(
    CategorieModel categorie,
    XFile? imageFile,
  ) async {
    try {
      var categorieDoc = await _categorie.doc(categorie.categorieName).get();
      if (categorieDoc.exists) {
        toastInfo("Cette categorie existe deja");
      }

      String? imageUrl;
      if (imageFile != null) {
        imageUrl = await _uploadCategorieImage(imageFile);
      }

      String documentId =
          categorie.id.isEmpty ? _categorie.doc().id : categorie.id;

      final newCategorie = CategorieModel(
        id: documentId,
        categorieName: categorie.categorieName,
        categorieImage: imageUrl ?? '',
      );

      return _categorie.doc(documentId).set(newCategorie.toMap());
    } on FirebaseException catch (e) {
      throw e.message.toString();
    } catch (e) {
      throw e.toString();
    }
  }

  Future<String> _uploadCategorieImage(XFile imageFile) async {
    final ref = FirebaseStorage.instance
        .ref()
        .child("categories")
        .child(imageFile.name);
    await ref.putFile(File(imageFile.path));

    return ref.getDownloadURL();
  }

  Stream<List<CategorieModel>> getAllCategories() {
    return _categorie.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return CategorieModel.fromMap(doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }

  Future<CategorieModel> getCategoryById(String uid) async {
    try {
      final snapshot = await _categorie.doc(uid).get();
      return CategorieModel.fromMap(snapshot.data() as Map<String, dynamic>);
    } catch (e) {
      throw e.toString();
    }
  }

  CollectionReference get _categorie =>
      FirebaseFirestore.instance.collection("categories");
}
