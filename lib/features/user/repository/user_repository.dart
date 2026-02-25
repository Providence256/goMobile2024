import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/user/model/user_model.dart';
import 'package:image_picker/image_picker.dart';

class UserRepository {
  static Future<UserCredential> createUser(
      String email, String password) async {
    final credential = FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    return credential;
  }

  static Future<void> addUserInfo(UserModel user) async {
    try {
      await FirebaseFirestore.instance
          .collection("users")
          .doc(user.id)
          .set(user.toMap());
    } on FirebaseException catch (e) {
      throw e.message.toString();
    } catch (e) {
      throw e.toString();
    }
  }

  Stream<UserModel> getUserDetails(String uid) {
    return _users.doc(uid).snapshots().map((snapshot) {
      return UserModel.fromMap(snapshot.data() as Map<String, dynamic>);
    });
  }

  Stream<List<UserModel>> getAllUsers() {
    return _users.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }

  Future<void> updateUserData(UserModel user, XFile? imagePath) async {
    String? imageUrl;

    if (imagePath != null) {
      imageUrl = await _uploadUserImage(imagePath);
    }
    final updatedUser = UserModel(
      id: user.id,
      username: user.username,
      email: user.email,
      telephone: user.telephone,
      profilePic: imageUrl ?? user.profilePic,
      role: user.role,
    );

    await _users.doc(user.id).update(updatedUser.toMap());
  }

  Future<void> changePassword(
      String currentPassword, String newPassword, String email) async {
    try {
      AuthCredential creds =
          EmailAuthProvider.credential(email: email, password: currentPassword);
      User? user = FirebaseAuth.instance.currentUser;

      await user?.reauthenticateWithCredential(creds);

      await user?.updatePassword(newPassword);
      toastInfo(
        "Mot de passe changé avec succès",
        backgroundColor: Colors.green,
      );
    } catch (e) {
      // throw e.toString();
      toastInfo("Votre ancien mot de passe est Incorecte");
    }
  }

  Future<String> _uploadUserImage(XFile imageFile) async {
    final ref =
        FirebaseStorage.instance.ref().child('users').child(imageFile.name);
    await ref.putFile(File(imageFile.path));

    return ref.getDownloadURL();
  }

  CollectionReference get _users =>
      FirebaseFirestore.instance.collection("users");
}
