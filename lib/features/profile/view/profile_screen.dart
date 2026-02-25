import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_image_string.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:go_mobile/common/widgets/curved_widget.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/profile/view/widget/profile_menu_list.dart';
import 'package:go_mobile/features/sign_in/controller/signin_controller.dart';
import 'package:go_mobile/features/sign_in/provider/signin_provider.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileMenu = ProfileMenuList().profileList;
    final userDetailsProvider = ref.watch(userDetailsControllerProvider);
    final signInController = SigninController(ref: ref);

    return Scaffold(
      body: Stack(
        children: [
          CurvedEdgetWidget(
            child: Container(
              height: 150.h,
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withOpacity(0.8),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                text16Normal(
                  text: "PROFILE",
                  color: Colors.white,
                ),
                SizedBox(height: 10.h),
                Center(
                  child: Container(
                    height: 120.w,
                    width: 120.w,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            spreadRadius: 1,
                            blurRadius: 2,
                            color: Colors.grey.withOpacity(0.5),
                          )
                        ]),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(120.r),
                      child: userDetailsProvider.isLoading
                          ? const Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primaryColor,
                              ),
                            )
                          : CachedNetworkImage(
                              imageUrl: userDetailsProvider.value!.profilePic,
                              imageBuilder: (context, imageProvider) =>
                                  Container(
                                decoration: BoxDecoration(
                                  image: DecorationImage(image: imageProvider),
                                ),
                              ),
                              placeholder: (context, url) => CircleAvatar(
                                radius: 30.r,
                                backgroundImage:
                                    const AssetImage(AppImageString.profile),
                              ),
                              errorWidget: (context, url, error) =>
                                  Text("error is $error"),
                            ),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                text16Normal(
                  text: userDetailsProvider.isLoading
                      ? ''
                      : userDetailsProvider.value!.username,
                ),
                SizedBox(height: 20.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: ListView.separated(
                    shrinkWrap: true,
                    separatorBuilder: (context, index) => SizedBox(
                      height: 12.h,
                    ),
                    itemCount: profileMenu.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () => profileMenu[index]['routerName'] ==
                                '/logout'
                            ? showPopUpDialog(context,
                                text:
                                    "Êtes vous sûr de vouloir vous déconnecter?",
                                icon: Iconsax.warning_2_copy, onPressed: () {
                                signInController.logout();
                              })
                            : Navigator.of(context)
                                .pushNamed(profileMenu[index]['routerName']),
                        child: Container(
                          width: double.infinity,
                          height: 53.h,
                          padding: EdgeInsets.only(left: 10.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8.r),
                            boxShadow: [
                              BoxShadow(
                                spreadRadius: 1,
                                blurRadius: 3,
                                color: Colors.grey.withOpacity(0.5),
                              )
                            ],
                          ),
                          child: Row(
                            children: [
                              Icon(
                                profileMenu[index]['icon'],
                                color: profileMenu[index]['routerName'] ==
                                        '/logout'
                                    ? Colors.red
                                    : AppColors.secondaryColor,
                              ),
                              SizedBox(width: 10.w),
                              text14Normal(
                                text: profileMenu[index]['title'],
                                color: profileMenu[index]['routerName'] ==
                                        '/logout'
                                    ? Colors.red
                                    : AppColors.secondaryColor,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}


//  Image.network(
//                               height: 120.h,
//                               userDetailsProvider.value!.profilePic,
//                               fit: BoxFit.cover,
//                             )