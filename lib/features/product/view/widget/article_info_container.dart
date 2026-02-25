import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/widgets/app_text_form_field.dart';
import 'package:go_mobile/features/product/models/product_model.dart';
import 'package:go_mobile/features/product/provider/product_provider.dart';

class ArticleInfo extends ConsumerWidget {
  const ArticleInfo({
    super.key,
    required this.product,
  });
  final ProductModel product;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productProvider = ref.watch(addProductNotifierProvider(product));

    return Column(
      children: [
        appTextFormField(
          initialValue: productProvider.designation,
          labelText: "Nom de l'article",
          onChanged: (value) {
            ref
                .watch(addProductNotifierProvider(product).notifier)
                .onDesignationChange(value);
          },
        ),
        SizedBox(height: 20.h),
        appTextFormField(
            initialValue: productProvider.description,
            maxLines: 3,
            alignLabelWithHint: true,
            labelText: "Déscription de l'article",
            onChanged: (value) {
              ref
                  .watch(addProductNotifierProvider(product).notifier)
                  .onDesCriptionChange(value);
            }),
      ],
    );
  }
}
