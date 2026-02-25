import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/layout/grid_layout.dart';
import 'package:go_mobile/common/layout/product_card.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:go_mobile/common/widgets/detail_image_container.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/brand/provider/brand_provider.dart';
import 'package:go_mobile/features/product/provider/product_provider.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class BrandDetail extends ConsumerStatefulWidget {
  const BrandDetail({super.key});

  @override
  ConsumerState<BrandDetail> createState() => _BrandDetailState();
}

class _BrandDetailState extends ConsumerState<BrandDetail> {
  late String args;
  late String brandName;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    var id = ModalRoute.of(context)?.settings.arguments as Map;
    args = id['brandId'];
    brandName = id['brandName'];
  }

  @override
  Widget build(BuildContext context) {
    final brandData = ref.watch(brandDetailControllerProvider(args));
    final productBrand = ref.watch(getProductListByBrandProvider(brandName));
    return Scaffold(
      body: brandData.when(
        data: (brand) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DetailImageContainer(
                    imageUrl: brand.brandImage,
                    onPressed: () {
                      showPopUpDialog(
                        context,
                        text:
                            "Vous êtes sûr de vouloir supprimer cette marque ?",
                        icon: Iconsax.trash_copy,
                        onPressed: () {},
                      );
                    }),
                Padding(
                  padding:
                      EdgeInsets.only(left: 24.w, right: 24.w, bottom: 24.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      text16Normal(text: brand.brandName),
                      SizedBox(height: 5.h),
                      productBrand.when(
                        data: (product) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              text13Normal(
                                  text:
                                      "Cette Marque a ${product.length} articles"),
                              SizedBox(height: 20.h),
                              product.isEmpty
                                  ? Center(
                                      child: text14Normal(
                                        text: "Cette marque n'a aucun article",
                                        color: AppColors.primaryColor,
                                      ),
                                    )
                                  : AppGridLayout(
                                      itemCount: product.length,
                                      itemBuilder: (_, index) => ProductCard(
                                        product: product[index],
                                        onTap: () {
                                          Navigator.of(context).pushNamed(
                                              "/product_detail",
                                              arguments: {
                                                'productId': product[index].id,
                                                'product': product[index],
                                              });
                                        },
                                      ),
                                    )
                            ],
                          );
                        },
                        error: (e, s) => Center(
                          child: Text("the product categorie error is $e"),
                        ),
                        loading: () => const CenterCircularIndicator(),
                      )
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        error: (e, s) => Text("the error is $e"),
        loading: () => const CenterCircularIndicator(),
      ),
    );
  }
}
