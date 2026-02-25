import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/widgets/app_text_form_field.dart';
import 'package:go_mobile/features/product/models/product_model.dart';
import 'package:go_mobile/features/product/provider/product_provider.dart';

class ArticlePriceInfo extends ConsumerWidget {
  const ArticlePriceInfo({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productProvider = ref.watch(AddProductNotifierProvider(product));

    return Column(
      children: [
        appTextFormField(
            initialValue: productProvider.price.toString(),
            labelText: "Prix",
            onChanged: (value) {
              double price = double.tryParse(value) ?? 0;
              ref
                  .watch(addProductNotifierProvider(product).notifier)
                  .onPriceChange(price);
            }),
        SizedBox(height: 15.h),
        appTextFormField(
          initialValue: productProvider.reduction.toString(),
          labelText: "Reduction",
          onChanged: (value) {
            double reduction = double.tryParse(value) ?? 0;
            ref
                .watch(addProductNotifierProvider(product).notifier)
                .onReductionChange(reduction);
          },
        ),
        SizedBox(height: 15.h),
        appTextFormField(
          initialValue: productProvider.stock.toString(),
          labelText: "Stock",
          onChanged: (value) {
            int stock = int.tryParse(value) ?? 0;
            ref
                .watch(addProductNotifierProvider(product).notifier)
                .onStockChange(stock);
          },
        ),
      ],
    );
  }
}
