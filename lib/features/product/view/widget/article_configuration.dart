import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:go_mobile/common/widgets/empty_dropdown.dart';
import 'package:go_mobile/features/brand/provider/brand_provider.dart';
import 'package:go_mobile/features/categorie/provider/categorie_provider.dart';
import 'package:go_mobile/features/product/models/product_model.dart';
import 'package:go_mobile/features/product/provider/product_provider.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class ArticleConfiguration extends ConsumerWidget {
  const ArticleConfiguration({
    super.key,
    required this.product,
  });
  final ProductModel product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categorieProvider = ref.watch(categorieListControllerProvider);
    final brandProvider = ref.watch(brandListControllerProvider);
    final productProvider = ref.watch(addProductNotifierProvider(product));
    return Column(
      children: [
        categorieProvider.when(
          data: (categories) {
            return DropdownButtonFormField(
              value: product.id == 'new' ? null : productProvider.categorie,
              iconSize: 0,
              hint: text14Normal(text: "Categorie"),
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
                  )),
              items: categories
                  .map(
                    (categorie) => DropdownMenuItem(
                      value: categorie.categorieName,
                      child: text14Normal(text: categorie.categorieName),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                ref
                    .read(addProductNotifierProvider(product).notifier)
                    .onCategorieChange(value!);
              },
            );
          },
          error: (e, s) => Center(
            child: Text("the error is $e"),
          ),
          loading: () => const EmptyDropdown(hintText: "Categorie"),
        ),
        SizedBox(height: 15.h),
        brandProvider.when(
          data: (brands) {
            return DropdownButtonFormField(
              value: product.id == 'new' ? null : productProvider.brand,
              iconSize: 0,
              hint: text14Normal(text: "Marque"),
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
                  )),
              items: brands
                  .map(
                    (brand) => DropdownMenuItem(
                      value: brand.brandName,
                      child: text14Normal(text: brand.brandName),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                ref
                    .read(addProductNotifierProvider(product).notifier)
                    .onBrandChange(value!);
              },
            );
          },
          error: (e, s) => Center(
            child: Text("the error is $e"),
          ),
          loading: () => const EmptyDropdown(hintText: "Marque"),
        )
      ],
    );
  }
}
