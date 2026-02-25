import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/providers/global_provider.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:go_mobile/common/utils/app_validation.dart';
import 'package:go_mobile/common/widgets/app_bar.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/features/sign_in/controller/signin_controller.dart';
import 'package:go_mobile/features/sign_in/provider/signin_provider.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  late TextEditingController oldPasswordController;
  late TextEditingController newPasswordController;
  late TextEditingController confirmPasswordController;

  @override
  void initState() {
    super.initState();
    oldPasswordController = TextEditingController();
    newPasswordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final hidePassword = ref.watch(hidePasswordProvider);
    final newPassword = ref.watch(newPassWordProvider);
    final confirmPassword = ref.watch(confirmPasswordProvider);
    final controller = SigninController(ref: ref);
    return Scaffold(
      appBar: buildAppBar(context: context, title: "Changer Mot de Passe"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                text14Normal(
                  text: "Entrez votre nouveau mot de passe et confirmez-le",
                  textAlign: TextAlign.center,
                  maxLines: 2,
                ),
                SizedBox(height: 25.h),
                TextFormField(
                  obscureText: hidePassword,
                  controller: oldPasswordController,
                  validator: (value) => AppValidation.validateEmptyText(
                      'Ancien mot de passe', value),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(
                      Iconsax.lock_copy,
                      color: AppColors.primaryColor,
                      size: 20,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        ref
                            .read(hidePasswordProvider.notifier)
                            .showPassword(!hidePassword);
                      },
                      icon: hidePassword
                          ? const Icon(Iconsax.eye_slash_copy)
                          : const Icon(Iconsax.eye_copy),
                    ),
                    labelText: "Ancien mot de Passe",
                  ),
                ),
                SizedBox(height: 15.h),
                TextFormField(
                  obscureText: newPassword,
                  controller: newPasswordController,
                  validator: (value) => AppValidation.validatePassword(value),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(
                      Iconsax.lock_circle,
                      color: AppColors.primaryColor,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        ref
                            .watch(newPassWordProvider.notifier)
                            .showNewPassword(!newPassword);
                      },
                      icon: newPassword
                          ? const Icon(Iconsax.eye_slash_copy)
                          : const Icon(Iconsax.eye_copy),
                    ),
                    labelText: "Nouveau mot de Passe",
                  ),
                ),
                SizedBox(height: 15.h),
                TextFormField(
                  obscureText: confirmPassword,
                  controller: confirmPasswordController,
                  validator: (value) => AppValidation.checkPassword(
                    value,
                    newPasswordController.text.trim(),
                  ),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(
                      Iconsax.lock_circle,
                      color: AppColors.primaryColor,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        ref
                            .watch(confirmPasswordProvider.notifier)
                            .showConfirmPass(!confirmPassword);
                      },
                      icon: confirmPassword
                          ? const Icon(Iconsax.eye_slash_copy)
                          : const Icon(Iconsax.eye_copy),
                    ),
                    labelText: "Confirmer mot de passe",
                  ),
                ),
                SizedBox(height: 30.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      LoaderScreen.openLoadingDialog(context);
                      try {
                        if (formKey.currentState!.validate()) {
                          await ref
                              .read(userDetailsControllerProvider.notifier)
                              .changePassword(
                                oldPasswordController.text.trim(),
                                newPasswordController.text.trim(),
                              );

                          if (context.mounted) {
                            LoaderScreen.stopLoading(context);
                          }
                          controller.logout();
                        }
                        if (context.mounted) LoaderScreen.stopLoading(context);
                      } catch (e) {
                        if (context.mounted) LoaderScreen.stopLoading(context);
                        throw e.toString();
                      }
                    },
                    child: text16Normal(
                      text: "Modifier",
                      color: Colors.white,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
