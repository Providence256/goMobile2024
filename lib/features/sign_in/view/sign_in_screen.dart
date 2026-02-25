import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/features/sign_in/view/widgets/sign_in_widget.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(top: 80.h, left: 24.w, right: 24.w),
            child: Column(
              children: [
                const SignIHeader(),
                SizedBox(height: 20.h),
                const SignInForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
