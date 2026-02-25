import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/sign_in/provider/signin_provider.dart';
import 'package:go_mobile/features/sign_in/repository/signin_repository.dart';
import 'package:go_mobile/global.dart';
import 'package:go_mobile/main.dart';

class SigninController {
  final WidgetRef ref;

  SigninController({required this.ref});

  Future<void> signInUser() async {
    var state = ref.watch(signInNotifierProvider);

    String email = state.email;
    String password = state.password;
    var context = ref.context;

    LoaderScreen.openLoadingDialog(context);

    if (state.email.isEmpty || email.isEmpty) {
      toastInfo("E-mail est obligatoire");
      LoaderScreen.stopLoading(context);
      return;
    }

    if (state.password.isEmpty || password.isEmpty) {
      toastInfo("Mot de passe est obligatoire");
      LoaderScreen.stopLoading(context);
      return;
    }

    try {
      final credential = await SigninRepository.signInUser(
        email,
        password,
      );

      if (credential.user == null) {
        toastInfo("utilisateur éronné");
      }
      if (!credential.user!.emailVerified) {
        toastInfo("vous devez verifié votre email");
      }

      Global.storageService
          .setString("REMEMBER_USER_DATA", credential.user!.email!);

      if (context.mounted) LoaderScreen.stopLoading(context);

      navKey.currentState?.pushNamedAndRemoveUntil(
        "/application",
        (route) => false,
      );
    } on FirebaseAuthException catch (e) {
      if (context.mounted) LoaderScreen.stopLoading(context);
      if (e.code == "user-not-found") {
        toastInfo("Utilisateur pas disponible");
      } else if (e.code == "wrong-password") {
        toastInfo("Mot de passe incorrect");
      }
    } catch (e) {
      if (context.mounted) LoaderScreen.stopLoading(context);
      throw e.toString();
    }
  }

  Future<void> logout() async {
    await SigninRepository.logout();
    Global.storageService.remove("REMEMBER_USER_DATA");
    navKey.currentState?.pushNamedAndRemoveUntil("/", (route) => false);
  }
}
