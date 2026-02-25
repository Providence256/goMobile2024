import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_image_string.dart';
import 'package:go_mobile/common/widgets/app_bar.dart';
import 'package:go_mobile/common/widgets/app_bottom_nav.dart';
import 'package:go_mobile/common/widgets/default_screen.dart';
import 'package:go_mobile/common/widgets/grid_container.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/features/brand/provider/brand_provider.dart';
import 'package:go_mobile/features/brand/view/widget/add_brand.dart';

class BrandScreen extends ConsumerWidget {
  const BrandScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brandProvider = ref.watch(brandListControllerProvider);

    return Scaffold(
      appBar: buildAppBar(context: context, title: "Liste des Marques"),
      body: brandProvider.when(
          data: (brand) {
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  children: [
                    brand.isEmpty
                        ? const DefaultScreen(
                            imageUrl: AppImageString.appBrand,
                            textMessage: "Aucune Marque disponible.",
                          )
                        : GridView.builder(
                            shrinkWrap: true,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              mainAxisExtent: 200,
                            ),
                            itemCount: brand.length,
                            itemBuilder: (context, index) {
                              return GridContainer(
                                onTap: () {
                                  Navigator.of(context)
                                      .pushNamed("/brand_detail", arguments: {
                                    'brandId': brand[index].id,
                                    'brandName': brand[index].brandName
                                  });
                                },
                                image: brand[index].brandImage,
                                title: brand[index].brandName,
                              );
                            },
                          ),
                  ],
                ),
              ),
            );
          },
          error: (e, s) => Text("the error is $e"),
          loading: () => const CenterCircularIndicator()),
      bottomNavigationBar: AppBottomNav(
        text: "Ajouter Marque",
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
            context: context,
            builder: (_) => SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: const AddBrand(),
              ),
            ),
          );
        },
      ),
    );
  }
}
