import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/providers/global_provider.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:go_mobile/common/widgets/app_bar.dart';
import 'package:go_mobile/common/widgets/app_bottom_nav.dart';
import 'package:go_mobile/common/widgets/color_choice_chip.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/features/product/controller/product_controller.dart';
import 'package:go_mobile/features/product/models/product_model.dart';
import 'package:go_mobile/features/product/provider/product_provider.dart';
import 'package:go_mobile/features/product/provider/single_product_provider.dart';
import 'package:go_mobile/features/product/view/widget/article_attribut.dart';
import 'package:go_mobile/features/product/view/widget/article_conf_container.dart';
import 'package:go_mobile/features/product/view/widget/article_configuration.dart';
import 'package:go_mobile/features/product/view/widget/article_info_container.dart';
import 'package:go_mobile/features/product/view/widget/article_price_info.dart';
import 'package:go_mobile/features/product/view/widget/article_stockage.dart';
import 'package:go_mobile/features/product/view/widget/article_variation_container.dart';
import 'package:go_mobile/features/product/view/widget/multiple_image.dart';

class AddProduct extends ConsumerStatefulWidget {
  const AddProduct({
    super.key,
  });

  @override
  ConsumerState<AddProduct> createState() => _AddProductState();
}

class _AddProductState extends ConsumerState<AddProduct> {
  late String args;
  late ProductModel product;

  @override
  void didChangeDependencies() {
    var productId = ModalRoute.of(context)!.settings.arguments as Map;
    args = productId['productId'];

    if (args != 'new') {
      product = productId['product'];

      Future.microtask(() {
        ref
            .read(attributTypeProvider.notifier)
            .setAttributes(product.productAttributes!);

        ref
            .read(productVariationProvider.notifier)
            .setVariations(product.productVariations!);
        ref
            .read(multipleImageUploadProvider.notifier)
            .setPhotos(product.images);
      });
    }

    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final attributProvider = ref.watch(attributTypeProvider);
    final variationsProvider = ref.watch(productVariationProvider);
    final controller = ProductController(ref: ref);
    final productState = ref.watch(singleProductProvider(args));
    final imageState = ref.watch(multipleImageUploadProvider);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: buildAppBar(
          context: context,
          title: args == 'new' ? "Ajouter l'article" : "Modifier l'article"),
      body: productState.isLoading
          ? const CenterCircularIndicator()
          : SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.all(10.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Article Information

                    ArticleConfContainer(
                      title: "Info sur l'article",
                      child: ArticleInfo(
                        product: productState.product!,
                      ),
                    ),
                    SizedBox(height: 15.h),
                    //Article Configuration
                    ArticleConfContainer(
                      title: "Configuration de l'article",
                      child: ArticleConfiguration(
                        product: productState.product!,
                      ),
                    ),
                    SizedBox(height: 15.h),

                    //Price Information
                    ArticleConfContainer(
                      title: "Informations sur le prix",
                      child: ArticlePriceInfo(
                        product: productState.product!,
                      ),
                    ),

                    //Attribut Information
                    SizedBox(height: 15.h),
                    text13Normal(text: 'Attribut', color: Colors.black),
                    SizedBox(height: 5.h),
                    const AttributContainer(),
                    attributProvider
                            .any((attr) => attr.name == Attribut.Stockage.name)
                        ? const StockageInputData()
                        : const SizedBox(),
                    attributProvider
                            .any((attr) => attr.name == Attribut.Couleur.name)
                        ? const GColorChoiceChip()
                        : const SizedBox(),
                    ((attributProvider.any((attr) =>
                                    attr.name == Attribut.Couleur.name) ||
                                attributProvider.any((attr) =>
                                    attr.name == Attribut.Stockage.name)) &&
                            variationsProvider.isNotEmpty)
                        ? const VariantPriceAndStockContainer()
                        : const SizedBox(),
                    SizedBox(height: 15.h),

                    //Product Images
                    text13Normal(
                        text: "Image de l'article", color: Colors.black),
                    SizedBox(height: 10.h),
                    const MultipleImage()
                  ],
                ),
              ),
            ),
      bottomNavigationBar: productState.isLoading
          ? const SizedBox()
          : AppBottomNav(
              text: args != 'new'
                  ? "Mise a jour de l'article"
                  : "Ajouter l'article",
              onPressed: () {
                controller.addProduct(productState.product!);
              },
            ),
    );
  }
}
