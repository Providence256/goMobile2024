import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class EmptyDropdown extends StatelessWidget {
  const EmptyDropdown({
    super.key,
    required this.hintText,
  });
  final String hintText;
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
      value: null,
      hint: text14Normal(text: hintText),
      iconSize: 0,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(
          vertical: 10.h,
          horizontal: 15.w,
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.grey,
            width: 0.5.w,
          ),
        ),
        suffixIcon: Icon(
          Iconsax.arrow_circle_down_copy,
          size: 16.sp,
        ),
      ),
      items: const [],
      onChanged: null,
    );
  }
}
