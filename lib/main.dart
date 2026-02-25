import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/routes/app_routes_name.dart';
import 'package:go_mobile/common/routes/routes.dart';
import 'package:go_mobile/common/utils/app_theme.dart';
import 'package:go_mobile/global.dart';

void main() async {
  await Global.init();
  runApp(const ProviderScope(child: MyApp()));
}

final GlobalKey<NavigatorState> navKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Go Mobile',
        theme: AppTheme.appThemeData,
        navigatorKey: navKey,
        initialRoute: AppRoutesNames.SPLASH_SCREEN,
        onGenerateRoute: AppRoutes.generateRouteSettings,
      ),
    );
  }
}
