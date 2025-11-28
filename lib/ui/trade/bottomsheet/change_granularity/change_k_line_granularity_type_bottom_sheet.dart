import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/trade/widget/k_line/types/granularity_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChangeKLineGranularityTypeBottomSheet extends StatelessWidget {
  static Future<GranularityType?> show({
    required BuildContext context,
    required List<GranularityType> moreOptions,
    GranularityType? currentSelectedMoreOption,
  }) async {
    return await UiBottomSheet.showBottomSheet(
      context: context,
      title: context.text.trade_kline_select_granularity,
      maxHeightFactor: 0.5,
      child: ChangeKLineGranularityTypeBottomSheet(
        moreOptions: moreOptions,
        currentSelectedMoreOption: currentSelectedMoreOption,
      ),
    );
  }

  final List<GranularityType> moreOptions;
  final GranularityType? currentSelectedMoreOption;
  const ChangeKLineGranularityTypeBottomSheet({super.key, required this.moreOptions, this.currentSelectedMoreOption});

  @override
  Widget build(BuildContext context) {
    List<List<GranularityType>> chunked = [];
    for (int i = 0; i < moreOptions.length; i += 2) {
      int end = (i + 2 < moreOptions.length) ? i + 2 : moreOptions.length;
      chunked.add(moreOptions.sublist(i, end));
    }

    return SizedBox(
      width: double.infinity,
      child: Column(
        children: chunked.map((row) {
          return Padding(
            padding: EdgeInsets.only(bottom: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: row.map((granularity) {
                final bool isSelected = currentSelectedMoreOption == granularity;
                int itemCount = row.length;

                // 计算每个 item 的宽度
                double itemWidthFactor = itemCount == 1 ? 1.0 : (itemCount == 2 ? 0.5 : 1 / 2);

                return Expanded(
                  flex: (itemWidthFactor * 1000).toInt(), // 防止浮点精度问题
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop(granularity);
                    },
                    child: Container(
                      margin: EdgeInsets.only(right: row.last == granularity ? 0 : 8.w),
                      padding: EdgeInsets.symmetric(vertical: 8.w, horizontal: 12.w),
                      decoration: BoxDecoration(
                        color: isSelected ? ColorName.main : Colors.transparent,
                        border: Border.all(color: isSelected ? ColorName.white : ColorName.ff929292, width: 1.w),
                        borderRadius: BorderRadius.circular(16.w),
                      ),
                      child: Text(
                        granularity.getDisplayName(context),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected ? ColorName.white : ColorName.ff929292,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          );
        }).toList(),
      ),
    );
  }
}
