import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/widgets/app_text_form_field.dart';
import 'package:go_mobile/features/product/provider/product_provider.dart';

class VariantPriceAndStockContainer extends ConsumerWidget {
  const VariantPriceAndStockContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final variations = ref.watch(productVariationProvider);
    // final attributProvider = ref.watch(attributTypeProvider);
    return ListView.builder(
        shrinkWrap: true,
        itemCount: variations.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          //Determine What to display based on the selected attributes
          String displayText = '';
          if (variations[index].attributesValues.length >= 2) {
            displayText = variations[index].attributesValues.values.join(' - ');
          } else {
            displayText = variations[index].attributesValues.values.join('');
          }

          //Price and Stock of each Variation
          final currentPrice = variations[index].price;
          final currentStock = variations[index].stock;

          return Container(
            width: double.infinity,
            height: 115.h,
            margin: EdgeInsets.only(top: 15.h),
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5.w),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  spreadRadius: 1,
                  blurRadius: 2,
                  color: AppColors.secondaryColor.withOpacity(0.2),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(TextSpan(children: [
                  const TextSpan(
                      text: "Variante:  ",
                      style: TextStyle(
                        color: AppColors.secondaryText,
                      )),
                  TextSpan(
                    text: displayText,
                    style: const TextStyle(
                      fontSize: 16,
                    ),
                  )
                ])),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Expanded(
                      child: appTextFormField(
                        initialValue: currentPrice.toString(),
                        labelText: "prix",
                        onChanged: (value) {
                          double price = double.tryParse(value) ?? 0;
                          ref
                              .read(productVariationProvider.notifier)
                              .onPriceChange(index, price);
                        },
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: appTextFormField(
                        initialValue: currentStock.toString(),
                        labelText: "Stock",
                        onChanged: (value) {
                          int stock = int.tryParse(value) ?? 0;
                          ref
                              .read(productVariationProvider.notifier)
                              .onStockChange(index, stock);
                        },
                      ),
                    )
                  ],
                )
              ],
            ),
          );
        });
  }
}
