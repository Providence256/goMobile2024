import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_image_string.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:go_mobile/common/widgets/app_bar.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/features/user/provider/signup_provider.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class UserScreen extends ConsumerWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userListProvider = ref.watch(userListControllerProvider);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryColor,
        child: const Icon(
          Iconsax.user_add_copy,
          color: Colors.white,
          size: 30,
        ),
        onPressed: () {
          Navigator.of(context).pushNamed("/add_user");
        },
      ),
      appBar: buildAppBar(
        context: context,
        title: "Liste des Utilisateurs",
      ),
      body: userListProvider.when(
        data: (user) {
          return ListView.separated(
            shrinkWrap: true,
            itemCount: user.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(left: 8.w, right: 0.w, top: 8.h),
                child: ListTile(
                  leading: CachedNetworkImage(
                    imageUrl: user[0].profilePic,
                    imageBuilder: (context, imageProvider) => CircleAvatar(
                      radius: 30.r,
                      backgroundImage: imageProvider,
                    ),
                    placeholder: (context, url) => CircleAvatar(
                      radius: 30.r,
                      backgroundImage: const AssetImage(AppImageString.profile),
                    ),
                    errorWidget: (context, url, error) =>
                        Text("error is $error"),
                  ),
                  title: text16Normal(
                    text: user[0].username,
                    fontWeight: FontWeight.bold,
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      text13Normal(text: user[0].email),
                      text13Normal(
                        text: user[0].role,
                        color: Colors.red,
                      ),
                    ],
                  ),
                  trailing: IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Iconsax.trash_copy,
                      color: AppColors.primaryColor,
                      size: 22.sp,
                    ),
                  ),
                ),
              );
            },
            separatorBuilder: (ctx, index) => Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: const Divider(),
            ),
          );
        },
        error: (e, s) => Text("The error is $e"),
        loading: () => const CenterCircularIndicator(),
      ),
    );
  }
}
