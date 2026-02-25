import 'package:go_mobile/features/user/model/user_model.dart';
import 'package:go_mobile/features/user/provider/signup_state.dart';
import 'package:go_mobile/features/user/repository/user_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'signup_provider.g.dart';

@riverpod
class SignupNotifier extends _$SignupNotifier {
  @override
  SignupState build() {
    return SignupState(
      username: '',
      email: '',
      telephone: '',
      password: '',
      rePassword: '',
    );
  }

  void onUsernameChange(String username) {
    state = state.copyWith(username: username);
  }

  void onEmailChange(String email) {
    state = state.copyWith(email: email);
  }

  void onTelephoneChange(String telephone) {
    state = state.copyWith(telephone: telephone);
  }

  void onPasswordChange(String password) {
    state = state.copyWith(password: password);
  }

  void onRePasswordChange(String rePassword) {
    state = state.copyWith(rePassword: rePassword);
  }
}

@riverpod
Stream<List<UserModel>> userListController(UserListControllerRef ref) {
  final repository = UserRepository();
  final response = repository.getAllUsers();

  return response;
}
