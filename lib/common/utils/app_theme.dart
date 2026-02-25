import 'package:flutter/material.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_elevated_button_theme.dart';
import 'package:go_mobile/common/utils/app_input_text_theme.dart';

class AppTheme {
  static ThemeData appThemeData = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    fontFamily: "Montserrat",
    brightness: Brightness.light,
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.white,
      iconTheme: IconThemeData(color: AppColors.secondaryColor),
    ),
    inputDecorationTheme: GInputTextFieldTheme.lightInputDecorationTheme,
    elevatedButtonTheme: GElevatedButtonTheme.lightElevatedButtonTheme,
  );
}
