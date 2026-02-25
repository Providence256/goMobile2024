import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_mobile/common/providers/global_provider.dart';
import 'package:go_mobile/features/sign_in/provider/signin_state.dart';
import 'package:go_mobile/features/user/model/user_model.dart';
import 'package:go_mobile/features/user/repository/user_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'signin_provider.g.dart';

@riverpod
class SignInNotifier extends _$SignInNotifier {
  @override
  SigninState build() {
    return SigninState(
      email: '',
      password: '',
    );
  }

  void onEmailChange(String email) {
    state = state.copyWith(email: email);
  }

  void onPasswordChange(String password) {
    state = state.copyWith(password: password);
  }
}

@riverpod
class UserDetailsController extends _$UserDetailsController {
  @override
  Stream<UserModel?> build() {
    final auth = FirebaseAuth.instance;
    User? user = auth.currentUser;

    if (user != null) {
      final repository = UserRepository();
      return repository.getUserDetails(user.uid);
    }
    return Stream.value(null);
  }

  Future<void> updateUser(UserModel user) async {
    final auth = FirebaseAuth.instance;
    User? authUser = auth.currentUser;
    final imageProvider = ref.watch(imageUploadProvider);

    if (authUser != null) {
      final repository = UserRepository();
      await repository.updateUserData(user, imageProvider);
    }
  }

  Future<void> changePassword(String oldPassword, String newPassword) async {
    final auth = FirebaseAuth.instance;
    User? authUser = auth.currentUser;

    if (authUser != null) {
      final repository = UserRepository();
      await repository.changePassword(
        oldPassword,
        newPassword,
        authUser.email!,
      );
    }
  }
}
