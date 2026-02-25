import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:go_mobile/common/widgets/app_bottom_nav.dart';
import 'package:go_mobile/common/widgets/detail_image_container.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/product/models/product_model.dart';
import 'package:go_mobile/features/product/provider/product_provider.dart';
import 'package:go_mobile/features/product/view/product_detail/product_attributes.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class ProductDetail extends ConsumerStatefulWidget {
  const ProductDetail({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ProductDetailState();
}

class _ProductDetailState extends ConsumerState<ProductDetail> {
  late String args;
  late ProductModel product;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    var id = ModalRoute.of(context)!.settings.arguments as Map;
    args = id['productId'];
    product = id['product'];

    Future.microtask(() {
      ref
          .watch(attributTypeProvider.notifier)
          .setAttributes(product.productAttributes!);
    });
  }

  @override
  Widget build(BuildContext context) {
    final productData = ref.watch(getProductByIdProvider(args));
    return Scaffold(
        body: productData.when(
          data: (product) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DetailImageContainer(
                    imageUrl: product.images[0],
                    onPressed: () {
                      showPopUpDialog(
                        context,
                        text: "Vous êtes sûr de vouloir supprimer ce produit ?",
                        icon: Iconsax.trash_copy,
                        onPressed: () {},
                      );
                    },
                  ),
                  Padding(
                    padding:
                        EdgeInsets.only(left: 24.w, right: 24.w, bottom: 24.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        text16Normal(text: product.designation),
                        text14Normal(text: product.brand, color: Colors.grey),
                        text12Normal(
                            text: product.categorie, color: Colors.black54),
                        SizedBox(height: 10.h),
                        const ProductAttributesValues(),
                        SizedBox(height: 5.h),
                        text12Normal(text: "Description"),
                        SizedBox(height: 5.h),
                        text11Normal(
                          text: product.description,
                          color: Colors.grey,
                        )
                      ],
                    ),
                  )
                ],
              ),
            );
          },
          error: (e, s) => Center(
            child: Text("the product error is $e"),
          ),
          loading: () => const CenterCircularIndicator(),
        ),
        bottomNavigationBar: AppBottomNav(
          text: "Mise a jour de l'article",
          onPressed: () {
            Navigator.of(context).pushNamed("/add_product", arguments: {
              'productId': args,
              'product': product,
            });
          },
        ));
  }
}
