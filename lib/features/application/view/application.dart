import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/features/application/provider/application_nav_notifier.dart';
import 'package:go_mobile/features/application/view/widget/application_widget.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class Application extends ConsumerWidget {
  const Application({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(applicationNavIndexProvider);
    return Scaffold(
      body: appScreens(index: index),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(boxShadow: [
          BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, -3))
        ]),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            elevation: 1,
            backgroundColor: Colors.white,
            labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>(
              (states) {
                if (states.contains(WidgetState.selected)) {
                  return TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 14.sp,
                  );
                }
                return TextStyle(
                  color: AppColors.secondaryColor,
                  fontSize: 14.sp,
                );
              },
            ),
          ),
          child: NavigationBar(
            indicatorColor: AppColors.primaryColor.withOpacity(0.1),
            selectedIndex: index,
            onDestinationSelected: (value) {
              ref.read(applicationNavIndexProvider.notifier).changeIndex(value);
            },
            destinations: appDestination(),
          ),
        ),
      ),
    );
  }
}

List<NavigationDestination> appDestination() {
  return [
    NavigationDestination(
      selectedIcon: Icon(
        Iconsax.home,
        color: AppColors.primaryColor,
        size: 28.sp,
      ),
      icon: Icon(
        Iconsax.home_1_copy,
        size: 28.sp,
        color: AppColors.secondaryColor,
      ),
      label: "Dashboard",
    ),
    NavigationDestination(
      selectedIcon: Icon(
        Iconsax.profile_2user,
        color: AppColors.primaryColor,
        size: 28.sp,
      ),
      icon: Icon(
        Iconsax.profile_2user_copy,
        size: 28.sp,
        color: AppColors.secondaryColor,
      ),
      label: "Profile",
    ),
  ];
}
