import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:go_mobile/common/utils/helper_function.dart';
import 'package:go_mobile/features/product/provider/product_provider.dart';

class ProductAttributesValues extends ConsumerWidget {
  const ProductAttributesValues({
    super.key,
  });

  // final List<ProductAttributesValues> attributes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final attributesData = ref.watch(attributTypeProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var attribute in attributesData) ...[
          text13Normal(text: attribute.name!),
          Wrap(
            spacing: 8,
            children: [
              for (var value in attribute.values!)
                AttributeValues(
                  text: value,
                ),
            ],
          ),
        ]
      ],
    );
  }
}

class AttributeValues extends StatelessWidget {
  const AttributeValues({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: GHelperFunction.getSingleColor(text) != null
          ? const SizedBox()
          : text10Normal(text: text),
      selected: false,
      onSelected: (value) {},
      avatar: GHelperFunction.getSingleColor(text) != null
          ? Container(
              width: 50.w,
              height: 50.h,
              decoration: BoxDecoration(
                color: GHelperFunction.getSingleColor(text),
                borderRadius: BorderRadius.circular(50.w),
              ),
            )
          : null,
      shape: GHelperFunction.getSingleColor(text) != null
          ? const CircleBorder()
          : null,
      backgroundColor: GHelperFunction.getSingleColor(text),
      labelPadding: GHelperFunction.getSingleColor(text) != null
          ? const EdgeInsets.all(0)
          : null,
      padding: GHelperFunction.getSingleColor(text) != null
          ? const EdgeInsets.all(0)
          : null,
    );
  }
}
