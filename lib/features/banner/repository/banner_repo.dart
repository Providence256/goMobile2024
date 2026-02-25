import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:go_mobile/features/banner/models/banner_model.dart';
import 'package:image_picker/image_picker.dart';

class BannerRepo {
  Future<void> uploadBanner(XFile? imageFile) async {
    try {
      String? imageUrl;
      if (imageFile != null) {
        imageUrl = await _uploadBannerImage(imageFile);
      }

      final banner = BannerModel(bannerImage: '', id: '');

      String documentId = banner.id.isEmpty ? _banner.doc().id : banner.id;

      BannerModel newBanner = BannerModel(
        id: documentId,
        bannerImage: imageUrl ?? '',
      );

      return _banner.doc(documentId).set(newBanner.toMap());
    } on FirebaseException catch (e) {
      throw e.message!;
    } catch (e) {
      throw e.toString();
    }
  }

  Stream<List<BannerModel>> getAllBanners() {
    return _banner.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return BannerModel.fromMap(doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }

  Future<String> _uploadBannerImage(XFile imageFile) async {
    final ref =
        FirebaseStorage.instance.ref().child("banner").child(imageFile.name);

    await ref.putFile(File(imageFile.path));

    return await ref.getDownloadURL();
  }

  CollectionReference get _banner =>
      FirebaseFirestore.instance.collection("banner");
}
