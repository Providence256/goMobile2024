import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_image_string.dart';
import 'package:go_mobile/common/widgets/app_bar.dart';
import 'package:go_mobile/common/widgets/default_screen.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/product/provider/product_provider.dart';
import 'package:go_mobile/features/product/view/widget/product_container.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class ProductScreen extends ConsumerWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productList = ref.watch(productListControllerProvider);

    return Scaffold(
      appBar: buildAppBar(context: context, title: "Liste des Articles"),
      body: productList.when(
        data: (product) {
          return product.isEmpty
              ? const DefaultScreen(
                  imageUrl: AppImageString.appProduct,
                  textMessage:
                      "Aucun article disponible, cliquer sur + pour ajouter un nouvel article")
              : ListView.builder(
                  shrinkWrap: true,
                  itemCount: product.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return ProductContainer(
                      onTap: () {
                        Navigator.of(context)
                            .pushNamed("/product_detail", arguments: {
                          'productId': product[index].id,
                          'product': product[index],
                        });
                      },
                      imageUrl: product[index].images[0],
                      price: product[index].price.toString(),
                      text: product[index].designation,
                      onEditProduct: () {
                        Navigator.of(context)
                            .pushNamed("/add_product", arguments: {
                          'productId': product[index].id,
                          'product': product[index],
                        });
                      },
                      onDelete: () {
                        showPopUpDialog(
                          context,
                          text:
                              "Vous êtes sûr de vouloir supprimer ce produit ?",
                          icon: Iconsax.trash_copy,
                          onPressed: () {},
                        );
                      },
                    );
                  });
        },
        error: (e, s) => const DefaultScreen(
          imageUrl: AppImageString.appError,
          textMessage: "Une erreur s'est produite",
        ),
        loading: () => const CenterCircularIndicator(),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryColor,
        child: Icon(
          Iconsax.add_copy,
          color: Colors.white,
          size: 30.sp,
        ),
        onPressed: () {
          Navigator.of(context).pushNamed("/add_product", arguments: {
            'productId': 'new',
          });
        },
      ),
    );
  }
}
