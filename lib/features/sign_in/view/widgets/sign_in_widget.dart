import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/providers/global_provider.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:go_mobile/common/widgets/shop_logo.dart';
import 'package:go_mobile/features/sign_in/controller/signin_controller.dart';
import 'package:go_mobile/features/sign_in/provider/signin_provider.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class SignIHeader extends StatelessWidget {
  const SignIHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ShopLogo(),
        SizedBox(height: 20.h),
        text24Normal(text: "ADMINISTRATEUR"),
        text16Normal(
          text: "Connectez-vous comme administrateur",
          color: AppColors.secondaryText,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class SignInForm extends ConsumerWidget {
  const SignInForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signinProvider = ref.watch(signInNotifierProvider);
    final controller = SigninController(ref: ref);
    final hidePassword = ref.watch(hidePasswordProvider);
    return Column(
      children: [
        TextField(
          decoration: InputDecoration(
            prefixIcon: Icon(
              Icons.mail_outline,
              size: 20.sp,
            ),
            labelText: "E-mail",
          ),
          onChanged: (value) {
            ref.read(signInNotifierProvider.notifier).onEmailChange(value);
          },
        ),
        SizedBox(height: 15.h),
        TextField(
          obscureText: hidePassword,
          decoration: InputDecoration(
            prefixIcon: Icon(
              Icons.lock_outlined,
              size: 20.sp,
            ),
            labelText: "Mot de passe",
            suffixIcon: IconButton(
                onPressed: () {
                  ref
                      .watch(hidePasswordProvider.notifier)
                      .showPassword(!hidePassword);
                },
                icon: hidePassword
                    ? Icon(
                        Iconsax.eye_slash_copy,
                        size: 18.sp,
                      )
                    : Icon(
                        Iconsax.eye_copy,
                        size: 18.sp,
                      )),
          ),
          onChanged: (value) {
            ref.read(signInNotifierProvider.notifier).onPasswordChange(value);
          },
        ),
        SizedBox(height: 5.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: () {},
              child: text12Normal(
                text: "Mot de passe oublié?",
                color: AppColors.primaryColor,
              ),
            )
          ],
        ),
        SizedBox(height: 15.h),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              controller.signInUser();
            },
            child: const Text("Se connecter"),
          ),
        )
      ],
    );
  }
}
