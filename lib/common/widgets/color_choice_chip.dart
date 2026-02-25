import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_mobile/common/utils/app_text.dart';
import 'package:go_mobile/common/utils/helper_function.dart';
import 'package:go_mobile/features/product/provider/product_provider.dart';

class GColorChoiceChip extends ConsumerStatefulWidget {
  const GColorChoiceChip({super.key});

  @override
  ConsumerState<GColorChoiceChip> createState() => _GColorChoiceChipState();
}

class _GColorChoiceChipState extends ConsumerState<GColorChoiceChip> {
  @override
  Widget build(BuildContext context) {
    final colors = GHelperFunction.getColors();
    final selectedColors = ref.watch(colorNotifierProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10.h),
        text11Normal(text: 'Choisir couleurs disponible'),
        Wrap(
          spacing: 1,
          runSpacing: 1,
          children: colors.map((color) {
            return RawChip(
              label: color != null ? const SizedBox() : Text(color.toString()),
              shape: const CircleBorder(),
              selected: selectedColors.contains(color),
              selectedColor: color,
              avatar: Container(
                width: 50.w,
                height: 50.h,
                padding: const EdgeInsets.all(0),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(50.w),
                  border: Border.all(
                    width: 0.5,
                    color: Colors.grey.withOpacity(
                      0.1,
                    ),
                  ),
                ),
              ),
              labelPadding: const EdgeInsets.all(0),
              padding: const EdgeInsets.all(0),
              backgroundColor: color,
              checkmarkColor: Colors.white,
              onSelected: (selected) {
                ref
                    .read(colorNotifierProvider.notifier)
                    .toggleSelection(color!);
              },
            );
          }).toList(),
        )
      ],
    );
  }
}
