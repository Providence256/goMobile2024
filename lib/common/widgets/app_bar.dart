import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

AppBar buildAppBar({
  String title = "",
  required BuildContext context,
}) {
  return AppBar(
    backgroundColor: Colors.white,
    elevation: 5,
    shadowColor: Colors.grey.withOpacity(0.5),
    title: text14Normal(text: title, color: AppColors.secondaryColor),
    leading: IconButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: const Icon(
          Iconsax.arrow_left_copy,
          color: AppColors.secondaryColor,
        )),
  );
}

class ProfileAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ProfileAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(56.h);
}
