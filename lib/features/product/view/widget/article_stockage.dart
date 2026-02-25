import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_mobile/common/utils/app_colors.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:go_mobile/common/widgets/popup_message.dart';
import 'package:go_mobile/features/product/provider/product_provider.dart';

class StockageInputData extends ConsumerWidget {
  const StockageInputData({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storageList = ref.watch(storageNotifierProvider);
    final TextEditingController storageController = TextEditingController();
    return Column(
      children: [
        SizedBox(height: 10.h),
        Row(
          children: [
            Container(
              height: 50.h,
              width: 100.w,
              margin: EdgeInsets.only(
                right: 10.w,
              ),
              decoration: BoxDecoration(
                border: Border.all(
                  width: 1,
                  color: Colors.grey.withOpacity(0.5),
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(child: Text("Stockage")),
            ),
            Expanded(
              child: TextField(
                controller: storageController,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 12.h,
                    horizontal: 10.w,
                  ),
                ),
              ),
            ),
            SizedBox(width: 10.w),
            SizedBox(
              width: 60.w,
              height: 50.h,
              child: ElevatedButton(
                onPressed: () {
                  String storageInput = storageController.text.trim();

                  if (storageInput.isEmpty) {
                    toastInfo(
                      "Saisir une Capacité de stockage",
                      gravity: ToastGravity.TOP,
                    );
                  } else {
                    ref
                        .read(storageNotifierProvider.notifier)
                        .addStorage(storageInput);
                  }
                },
                child: text14Normal(
                  text: "Ajouter",
                  color: Colors.white,
                ),
              ),
            )
          ],
        ),
        storageList.isNotEmpty
            ? SizedBox(
                height: 35.h,
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemCount: storageList.length,
                    itemBuilder: (context, index) {
                      return Container(
                        height: 35.h,
                        margin: EdgeInsets.only(right: 5.w, top: 5.h),
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5.r),
                          color: AppColors.primaryColor.withOpacity(0.2),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            text13Normal(
                              text: storageList[index],
                              color: Colors.black,
                            ),
                            SizedBox(width: 10.w),
                            GestureDetector(
                              onTap: () {
                                ref
                                    .watch(storageNotifierProvider.notifier)
                                    .removeStorage(storageList[index]);
                              },
                              child: Icon(
                                Icons.clear,
                                size: 15.sp,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
              )
            : const SizedBox(),
      ],
    );
  }
}
