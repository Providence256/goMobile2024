import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/providers/global_provider.dart';
import 'package:go_mobile/common/widgets/app_bar.dart';
import 'package:go_mobile/common/widgets/app_bottom_nav.dart';
import 'package:go_mobile/features/user/controller/user_controller.dart';
import 'package:go_mobile/features/user/provider/signup_provider.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class AddUser extends ConsumerStatefulWidget {
  const AddUser({super.key});

  @override
  ConsumerState<AddUser> createState() => _AddUserState();
}

class _AddUserState extends ConsumerState<AddUser> {
  late UserController _controller;
  @override
  void initState() {
    _controller = UserController(ref: ref);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final regProvider = ref.watch(signupNotifierProvider);
    final hidePassword = ref.watch(hidePasswordProvider);
    final hideConfirmPass = ref.watch(confirmPasswordProvider);
    return Scaffold(
      appBar: buildAppBar(context: context, title: "Ajouter Administrateur"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 24.w, right: 24.w, top: 50.h),
          child: Column(
            children: [
              TextField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(
                    Icons.person_outline,
                  ),
                  labelText: "Nom Utilisateur",
                ),
                onChanged: (value) {
                  ref
                      .read(signupNotifierProvider.notifier)
                      .onUsernameChange(value);
                },
              ),
              SizedBox(height: 15.h),
              TextField(
                decoration: const InputDecoration(
                  prefixIcon: Icon(
                    Icons.mail_outline,
                  ),
                  labelText: "E-mail",
                ),
                onChanged: (value) {
                  ref
                      .read(signupNotifierProvider.notifier)
                      .onEmailChange(value);
                },
              ),
              SizedBox(height: 15.h),
              TextField(
                decoration: InputDecoration(
                  prefixIcon: CountryCodePicker(
                    initialSelection: "CD",
                    padding: EdgeInsets.zero,
                    flagDecoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  labelText: "Telephone",
                ),
                onChanged: (value) {
                  ref
                      .read(signupNotifierProvider.notifier)
                      .onTelephoneChange(value);
                },
              ),
              SizedBox(height: 15.h),
              TextField(
                obscureText: hidePassword,
                decoration: InputDecoration(
                  prefixIcon: const Icon(
                    Icons.lock_outline,
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      ref
                          .watch(hidePasswordProvider.notifier)
                          .showPassword(!hidePassword);
                    },
                    icon: hidePassword
                        ? const Icon(Iconsax.eye_slash_copy)
                        : const Icon(Iconsax.eye_copy),
                  ),
                  labelText: "Mot de passe",
                ),
                onChanged: (value) {
                  ref
                      .read(signupNotifierProvider.notifier)
                      .onPasswordChange(value);
                },
              ),
              SizedBox(height: 15.h),
              TextField(
                obscureText: hideConfirmPass,
                decoration: InputDecoration(
                  prefixIcon: const Icon(
                    Icons.lock_outline,
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      ref
                          .watch(confirmPasswordProvider.notifier)
                          .showConfirmPass(!hideConfirmPass);
                    },
                    icon: hideConfirmPass
                        ? const Icon(Iconsax.eye_slash_copy)
                        : const Icon(Iconsax.eye_copy),
                  ),
                  labelText: "Confirmer Mot de passe",
                ),
                onChanged: (value) {
                  ref
                      .read(signupNotifierProvider.notifier)
                      .onRePasswordChange(value);
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        text: "Ajouter Administrateur",
        onPressed: () {
          _controller.addUser();
        },
      ),
    );
  }
}
