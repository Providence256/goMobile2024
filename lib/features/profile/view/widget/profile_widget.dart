import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget appTextField({
  String text = "",
  bool readOnly = false,
  TextEditingController? controller,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text.rich(
        TextSpan(children: [
          TextSpan(
            text: text,
          ),
          readOnly
              ? const TextSpan(
                  text: "  (Non Changeable)",
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 11,
                  ))
              : const TextSpan(text: "")
        ]),
      ),
      SizedBox(height: 5.h),
      Container(
        width: 325.w,
        height: 50.h,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: Colors.grey),
            boxShadow: [
              BoxShadow(
                  spreadRadius: 1,
                  blurRadius: 2,
                  color: Colors.grey.withOpacity(0.5))
            ]),
        child: SizedBox(
          width: 280.w,
          height: 50.h,
          child: TextFormField(
            controller: controller,
            decoration: InputDecoration(
              hintText: text,
              border: const OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.transparent,
                  width: 0,
                ),
              ),
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.transparent,
                ),
              ),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.transparent,
                ),
              ),
              disabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(
                  color: Colors.transparent,
                ),
              ),
            ),
            onChanged: (value) {},
            maxLines: 1,
            autocorrect: false,
            readOnly: readOnly,
          ),
        ),
      )
    ],
  );
}

