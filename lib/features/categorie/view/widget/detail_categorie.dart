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
import 'package:go_mobile/features/categorie/provider/categorie_provider.dart';
import 'package:go_mobile/features/product/provider/product_provider.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class DetailCategorie extends ConsumerStatefulWidget {
  const DetailCategorie({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _DetailCategorieState();
}

class _DetailCategorieState extends ConsumerState<DetailCategorie> {
  late String args;
  late String categorieName;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    var id = ModalRoute.of(context)?.settings.arguments as Map;
    args = id['categorieId'];
    categorieName = id['categorieName'];
  }

  @override
  Widget build(BuildContext context) {
    final categorieData = ref.watch(categorieDetailControllerProvider(args));
    final productCategorie =
        ref.watch(getProductListByCategoryProvider(categorieName));
    return Scaffold(
      body: categorieData.when(
        data: (categorie) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DetailImageContainer(
                    imageUrl: categorie.categorieImage,
                    onPressed: () {
                      showPopUpDialog(
                        context,
                        text:
                            "Vous êtes sûr de vouloir supprimer cette categorie ?",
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
                      text16Normal(text: categorie.categorieName),
                      SizedBox(height: 5.h),
                      productCategorie.when(
                        data: (product) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              text13Normal(
                                  text:
                                      "Cette categorie a ${product.length} articles"),
                              SizedBox(height: 20.h),
                              product.isEmpty
                                  ? Center(
                                      child: text14Normal(
                                        text:
                                            "Cette categorie n'a aucun article",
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
                          child: Center(
                              child: Text("the product categorie error is $e")),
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
