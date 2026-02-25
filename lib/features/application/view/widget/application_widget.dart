import 'package:flutter/material.dart';
import 'package:go_mobile/features/home/view/home_screen.dart';
import 'package:go_mobile/features/profile/view/profile_screen.dart';

Widget appScreens({int index = 0}) {
  List<Widget> screens = [
    const HomeScreen(),
    const ProfileScreen(),
  ];

  return screens[index];
}
