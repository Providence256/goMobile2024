import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_image_string.dart';
import 'package:go_mobile/common/widgets/app_bar.dart';
import 'package:go_mobile/common/widgets/app_bottom_nav.dart';
import 'package:go_mobile/common/widgets/default_screen.dart';
import 'package:go_mobile/common/widgets/grid_container.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/features/categorie/provider/categorie_provider.dart';
import 'package:go_mobile/features/categorie/view/widget/add_categorie.dart';

class CategorieScreen extends ConsumerWidget {
  const CategorieScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categorieProvider = ref.watch(categorieListControllerProvider);

    return Scaffold(
      appBar: buildAppBar(context: context, title: "Liste des Categories"),
      body: categorieProvider.when(
        data: (categorie) {
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(24.w),
              child: Column(
                children: [
                  categorie.isEmpty
                      ? const DefaultScreen(
                          imageUrl: AppImageString.appCategories,
                          textMessage: "Aucune Categorie disponible")
                      : GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            mainAxisExtent: 200,
                          ),
                          itemCount: categorie.length,
                          itemBuilder: (context, index) {
                            return GridContainer(
                              image: categorie[index].categorieImage,
                              title: categorie[index].categorieName,
                              onTap: () {
                                Navigator.of(context)
                                    .pushNamed("/detail_categorie", arguments: {
                                  'categorieId': categorie[index].id,
                                  'categorieName':
                                      categorie[index].categorieName
                                });
                              },
                            );
                          },
                        ),
                ],
              ),
            ),
          );
        },
        error: (e, s) => Center(
          child: Text("error is $e"),
        ),
        loading: () => const CenterCircularIndicator(),
      ),
      bottomNavigationBar: AppBottomNav(
        text: "Ajouter Categorie",
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => SingleChildScrollView(
              child: Container(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: const AddCategorie()),
            ),
          );
        },
      ),
    );
  }
}
