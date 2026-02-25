import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_image_string.dart';
import 'package:go_mobile/common/widgets/app_bar.dart';
import 'package:go_mobile/common/widgets/app_bottom_nav.dart';
import 'package:go_mobile/common/widgets/default_screen.dart';
import 'package:go_mobile/common/widgets/loader_screen.dart';
import 'package:go_mobile/common/widgets/shop_logo.dart';
import 'package:go_mobile/features/banner/provider/banner_provider.dart';
import 'package:go_mobile/features/banner/view/widget/add_banner.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class BannerScreen extends ConsumerWidget {
  const BannerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bannerProvider = ref.watch(bannerListControllerProvider);
    return Scaffold(
      appBar: buildAppBar(
        title: "Liste des bannières",
        context: context,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            children: [
              bannerProvider.when(
                data: (banner) {
                  return banner.isEmpty
                      ? const DefaultScreen(
                          imageUrl: AppImageString.appBanner,
                          textMessage: "Aucune Bannière disponible")
                      : ListView.builder(
                          shrinkWrap: true,
                          itemCount: banner.length,
                          itemBuilder: (_, index) {
                            return Container(
                              height: 175.h,
                              width: double.infinity,
                              margin: EdgeInsets.only(bottom: 10.h),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16.w),
                              ),
                              child: CachedNetworkImage(
                                imageUrl: banner[index].bannerImage,
                                imageBuilder: (context, imageProvider) => Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(16.w),
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: imageProvider,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      right: 0,
                                      child: IconButton(
                                        onPressed: () {},
                                        icon: const Icon(
                                          Iconsax.trash_copy,
                                          color: AppColors.primaryColor,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                placeholder: (context, url) => Container(
                                  width: double.infinity,
                                  height: 175.h,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      width: 1,
                                      color: Colors.grey.withOpacity(0.5),
                                    ),
                                    borderRadius: BorderRadius.circular(16.w),
                                  ),
                                  child: const ShopLogo(),
                                ),
                                errorWidget: (context, url, error) =>
                                    Text("$error"),
                              ),
                            );
                          });
                },
                error: (e, s) => Text("Error is $e"),
                loading: () => const CenterCircularIndicator(),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        text: "Ajouter bannière",
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (_) => const AddBanner(),
          );
        },
      ),
    );
  }
}
