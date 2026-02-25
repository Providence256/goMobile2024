import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/providers/global_provider.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:go_mobile/common/widgets/curved_widget.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/profile/view/widget/profile_widget.dart';
import 'package:go_mobile/features/sign_in/provider/signin_provider.dart';
import 'package:go_mobile/features/user/model/user_model.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:image_picker/image_picker.dart';

class ChangeProfileScreen extends ConsumerStatefulWidget {
  const ChangeProfileScreen({super.key});

  @override
  ConsumerState<ChangeProfileScreen> createState() =>
      _ChangeProfileScreenState();
}

class _ChangeProfileScreenState extends ConsumerState<ChangeProfileScreen> {
  late TextEditingController usernameController;
  late TextEditingController telephoneController;
  late TextEditingController emailController;

  @override
  void initState() {
    super.initState();
    usernameController = TextEditingController();
    telephoneController = TextEditingController();
    emailController = TextEditingController();
  }

  @override
  void dispose() {
    usernameController.dispose();
    telephoneController.dispose();
    emailController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userDetailsController = ref.watch(userDetailsControllerProvider);
    XFile? imageProvider = ref.watch(imageUploadProvider);
    return Scaffold(
      body: SingleChildScrollView(
        child: Stack(
          children: [
            CurvedEdgetWidget(
              child: Container(
                height: 170.h,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withOpacity(0.8),
                ),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  userDetailsController.when(
                      data: (user) {
                        if (user != null) {
                          usernameController.text = user.username;
                          telephoneController.text = user.telephone;
                          emailController.text = user.email;
                        }
                        return Column(
                          children: [
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  icon: const Icon(
                                    Icons.arrow_back,
                                    color: Colors.white,
                                  ),
                                )
                              ],
                            ),
                            text16Normal(
                              text: "PROFILE",
                              color: Colors.white,
                            ),
                            Center(
                              child: Stack(
                                children: [
                                  Container(
                                    height: 110.w,
                                    width: 110.w,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            spreadRadius: 1,
                                            blurRadius: 2,
                                            color: Colors.grey.withOpacity(0.5),
                                          )
                                        ]),
                                    child: ClipRRect(
                                      borderRadius:
                                          BorderRadius.circular(110.r),
                                      child: imageProvider != null
                                          ? Image.file(
                                              height: 110.h,
                                              File(imageProvider.path),
                                              fit: BoxFit.cover,
                                            )
                                          : Image.network(
                                              height: 110.h,
                                              userDetailsController
                                                  .value!.profilePic,
                                              fit: BoxFit.cover,
                                            ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    right: 5,
                                    child: GestureDetector(
                                      onTap: () async {
                                        await ref
                                            .read(imageUploadProvider.notifier)
                                            .selectPhoto();
                                      },
                                      child: Container(
                                        height: 30.h,
                                        width: 30.w,
                                        decoration: BoxDecoration(
                                            color: Colors.white,
                                            shape: BoxShape.circle,
                                            boxShadow: [
                                              BoxShadow(
                                                blurRadius: 5,
                                                spreadRadius: 1,
                                                color: Colors.grey
                                                    .withOpacity(0.5),
                                              )
                                            ]),
                                        child: const Icon(
                                          Iconsax.camera_copy,
                                          size: 17,
                                          color: AppColors.primaryColor,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            SizedBox(height: 20.h),
                            appTextField(
                              text: "Nom Utilisateur",
                              controller: usernameController,
                            ),
                            SizedBox(height: 5.h),
                            appTextField(
                              text: "Téléphone",
                              controller: telephoneController,
                            ),
                            SizedBox(height: 5.h),
                            appTextField(
                              text: "Email",
                              readOnly: true,
                              controller: emailController,
                            ),
                          ],
                        );
                      },
                      error: (e, s) => Center(
                            child: Text(e.toString()),
                          ),
                      loading: () => const Center(
                            child: CircularProgressIndicator(),
                          ))
                ],
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, -3),
            )
          ],
        ),
        padding: const EdgeInsets.all(10),
        child: ElevatedButton(
          onPressed: () async {
            LoaderScreen.openLoadingDialog(context);
            try {
              final updatedUser = UserModel(
                id: userDetailsController.value!.id,
                username: usernameController.text,
                email: emailController.text,
                telephone: telephoneController.text,
                profilePic: userDetailsController.value!.profilePic,
                role: userDetailsController.value!.role,
              );

              await ref
                  .read(userDetailsControllerProvider.notifier)
                  .updateUser(updatedUser);

              toastInfo(
                "Profil mise a jour avec succès",
                backgroundColor: Colors.green,
              );

              if (context.mounted) Navigator.of(context).pop();
            } catch (e) {
              throw e.toString();
            } finally {
              if (context.mounted) LoaderScreen.stopLoading(context);
            }
          },
          child: text16Normal(
            text: "Mise a jour",
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
