import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:go_mobile/features/product/controller/product_controller.dart';
import 'package:go_mobile/features/product/provider/product_provider.dart';

class AttributContainer extends ConsumerWidget {
  const AttributContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var attributs = Attribut.values;
    final attributProvider = ref.watch(attributTypeProvider);
    return SizedBox(
      height: 50.h,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          shrinkWrap: true,
          itemCount: attributs.length,
          itemBuilder: (_, index) {
            return GestureDetector(
              onTap: () {
                ref
                    .read(attributTypeProvider.notifier)
                    .toggleAttribute(attributs[index]);
              },
              child: Container(
                height: 50.h,
                width: 100.w,
                margin: EdgeInsets.only(right: 10.w),
                decoration: BoxDecoration(
                  color: attributProvider
                          .any((attr) => attr.name == attributs[index].name)
                      ? AppColors.primaryColor
                      : null,
                  border: Border.all(
                    width: 0,
                    color: Colors.black54,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: text14Normal(
                    text: attributs[index].name,
                    color: attributProvider
                            .any((attr) => attr.name == attributs[index].name)
                        ? Colors.white
                        : Colors.black,
                  ),
                ),
              ),
            );
          }),
    );
  }
}
