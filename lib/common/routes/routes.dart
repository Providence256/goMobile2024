import 'package:flutter/material.dart';
import 'package:go_mobile/common/routes/app_routes_name.dart';
import 'package:go_mobile/features/application/view/application.dart';
import 'package:go_mobile/features/banner/view/banner_screen.dart';
import 'package:go_mobile/features/brand/view/brand_screen.dart';
import 'package:go_mobile/features/brand/view/widget/brand_detail.dart';
import 'package:go_mobile/features/categorie/view/categorie_screen.dart';
import 'package:go_mobile/features/categorie/view/widget/detail_categorie.dart';
import 'package:go_mobile/features/order/view/order_screen.dart';
import 'package:go_mobile/features/product/view/product_screen.dart';
import 'package:go_mobile/features/product/view/widget/add_product.dart';
import 'package:go_mobile/features/product/view/product_detail/product_detail.dart';
import 'package:go_mobile/features/profile/view/widget/change_password.dart';
import 'package:go_mobile/features/profile/view/widget/change_profile.dart';
import 'package:go_mobile/features/sign_in/view/sign_in_screen.dart';
import 'package:go_mobile/features/user/view/user_screen.dart';
import 'package:go_mobile/features/user/view/widget/add_user.dart';
import 'package:go_mobile/global.dart';
import 'package:go_mobile/splash_screen.dart';

class AppRoutes {
  static List<RouteEntity> routes() {
    return [
      RouteEntity(
          path: AppRoutesNames.SPLASH_SCREEN, page: const SplashScreen()),
      RouteEntity(path: AppRoutesNames.SIGN_IN, page: const SignInScreen()),
      RouteEntity(path: AppRoutesNames.APPLICATION, page: const Application()),
      RouteEntity(path: AppRoutesNames.BANNER, page: const BannerScreen()),
      RouteEntity(path: AppRoutesNames.USER, page: const UserScreen()),
      RouteEntity(path: AppRoutesNames.ADD_USER, page: const AddUser()),
      RouteEntity(path: AppRoutesNames.BRAND, page: const BrandScreen()),
      RouteEntity(path: AppRoutesNames.BRAND_DETAIL, page: const BrandDetail()),
      RouteEntity(path: AppRoutesNames.CATEGORY, page: const CategorieScreen()),
      RouteEntity(
          path: AppRoutesNames.CATEGORY_DETAIL, page: const DetailCategorie()),
      RouteEntity(path: AppRoutesNames.PRODUCT, page: const ProductScreen()),
      RouteEntity(
          path: AppRoutesNames.PRODUCT_DETAIL, page: const ProductDetail()),
      RouteEntity(
        path: AppRoutesNames.ADD_PRODUCT,
        page: const AddProduct(),
      ),
      RouteEntity(
        path: AppRoutesNames.ORDER,
        page: const OrderScreen(),
      ),
      RouteEntity(
          path: AppRoutesNames.CHANGE_PASSWORD,
          page: const ChangePasswordScreen()),
      RouteEntity(
          path: AppRoutesNames.CHANGE_PROFILE,
          page: const ChangeProfileScreen()),
    ];
  }

  static MaterialPageRoute generateRouteSettings(RouteSettings settings) {
    if (settings.name != null) {
      var result = routes().where((element) => element.path == settings.name);
      if (result.isNotEmpty) {
        if (result.first.path == AppRoutesNames.SIGN_IN) {
          bool isLoggedIn = Global.storageService.isLoggedIn();

          if (isLoggedIn) {
            return MaterialPageRoute(
              builder: (_) => const Application(),
              settings: settings,
            );
          } else {
            return MaterialPageRoute(
              builder: (_) => const SignInScreen(),
              settings: settings,
            );
          }
        } else {
          return MaterialPageRoute(
            builder: (_) => result.first.page,
            settings: settings,
          );
        }
      }
    }
    return MaterialPageRoute(
      builder: (_) => const SignInScreen(),
      settings: settings,
    );
  }
}

class RouteEntity {
  String path;
  Widget page;

  RouteEntity({
    required this.path,
    required this.page,
  });
}
