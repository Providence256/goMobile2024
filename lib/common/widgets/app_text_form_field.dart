import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

Widget appTextFormField({
  String labelText = "",
  int? maxLines = 1,
  bool alignLabelWithHint = false,
  TextEditingController? controller,
  String? initialValue,
  ValueChanged<String>? onChanged,
}) {
  return TextFormField(
    keyboardType: TextInputType.multiline,
    maxLines: maxLines,
    controller: controller,
    initialValue: initialValue,
    decoration: InputDecoration(
      alignLabelWithHint: alignLabelWithHint,
      labelText: labelText,
    ),
    onChanged: onChanged,
  );
}

class AppDropdownButton extends StatelessWidget {
  const AppDropdownButton({
    super.key,
    required this.hintText,
    required this.items,
    this.value,
    this.onChanged,
  });

  final String hintText;
  final List<DropdownMenuItem<String>> items;
  final String? value;
  final ValueChanged<String?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
      iconSize: 0,
      hint: text14Normal(text: hintText),
      decoration: InputDecoration(
          contentPadding:
              EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w),
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.grey,
              width: 0.5.w,
            ),
          ),
          suffixIcon: Icon(
            Iconsax.arrow_circle_down_copy,
            size: 16.sp,
          )),
      items: items,
      onChanged: onChanged,
    );
  }
}
