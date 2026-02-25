import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/user/model/user_model.dart';
import 'package:go_mobile/features/user/provider/signup_provider.dart';
import 'package:go_mobile/features/user/repository/user_repository.dart';

class UserController {
  final WidgetRef ref;

  UserController({required this.ref});

  Future<void> addUser() async {
    var state = ref.read(signupNotifierProvider);

    String username = state.username;
    String email = state.email;
    String telephone = state.telephone;
    String password = state.password;
    String rePassword = state.rePassword;
    var context = ref.context;

    LoaderScreen.openLoadingDialog(context);

    if (state.username.isEmpty || username.isEmpty) {
      toastInfo('Nom utilisateur est obligatoire');
      LoaderScreen.stopLoading(context);
      return;
    }

    if (state.email.isEmpty || email.isEmpty) {
      toastInfo("Email est obligatoire");
      LoaderScreen.stopLoading(context);
      return;
    }

    if (state.telephone.isEmpty || telephone.isEmpty) {
      toastInfo("Telephone est obligatoire");
      LoaderScreen.stopLoading(context);
      return;
    }

    if (state.password.isEmpty || password.isEmpty) {
      toastInfo("le mot de Passe est obligatoire");
      LoaderScreen.stopLoading(context);
      return;
    }

    if (state.rePassword.isEmpty || rePassword.isEmpty) {
      toastInfo("Confirmer votre mot de passe");
      LoaderScreen.stopLoading(context);
      return;
    }

    if (state.rePassword != state.password || rePassword != password) {
      toastInfo("le mot de passe n'est pas identique");
      LoaderScreen.stopLoading(context);
      return;
    }

    try {
      final credential = await UserRepository.createUser(email, password);
      if (credential.user != null) {
        await credential.user?.sendEmailVerification();
        await credential.user?.updateDisplayName(username);

        //Save User Information
        final newUSer = UserModel(
          id: credential.user!.uid,
          username: username,
          email: email,
          telephone: telephone,
          profilePic: "",
          role: "admin",
        );

        await UserRepository.addUserInfo(newUSer);

        toastInfo(
          "un email a été envoyé pour verifier votre compte",
          backgroundColor: Colors.green,
        );
      }
    } on FirebaseException catch (e) {
      if (context.mounted) LoaderScreen.stopLoading(context);
      if (e.code == 'weak-password') {
        toastInfo("mot de passe tout court");
        return;
      } else if (e.code == 'email-already-in-use') {
        toastInfo("email est deja utilisé");
        return;
      } else if (e.code == 'user-not-found') {
        toastInfo("Utilisateur pas disponible");
        return;
      }
    } catch (e) {
      throw e.toString();
    }

    if (context.mounted) LoaderScreen.stopLoading(context);
  }


  
}
