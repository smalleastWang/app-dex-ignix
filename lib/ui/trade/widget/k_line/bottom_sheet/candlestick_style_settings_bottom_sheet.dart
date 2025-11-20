import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/trade/widget/k_line/types/candlestick_style_type.dart';
import 'package:ignix/ui/trade/widget/mode_option_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CandlestickStyleSettingsBottomSheet extends StatefulWidget {
  static Future<CandlestickStyleType?> show(BuildContext context, CandlestickStyleType? currentCandlestickStyle) async {
    return await UiBottomSheet.showBottomSheet(
      context: context,
      title: context.text.trade_kline_candlestick_style_settings,
      child: CandlestickStyleSettingsBottomSheet(currentCandlestickStyle: currentCandlestickStyle),
      fixedHeight: 290.w,
    );
  }

  final CandlestickStyleType? currentCandlestickStyle;
  const CandlestickStyleSettingsBottomSheet({super.key, this.currentCandlestickStyle});

  @override
  State<CandlestickStyleSettingsBottomSheet> createState() => _CandlestickStyleSettingsBottomSheetState();
}

class _CandlestickStyleSettingsBottomSheetState extends State<CandlestickStyleSettingsBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(8.w),
          child: ModeOptionItemWidget(
            titleWidget:
                context.text.trade_kline_candlestick_style_classic.toText2(context.ts.labelValue.sp14.w500.style),
            descWidget: Row(
              children: [
                Container(
                  width: 20.w,
                  height: 20.w,
                  decoration: BoxDecoration(
                    color: CandlestickStyleType.classic.upColor,
                    borderRadius: BorderRadius.circular(4.w),
                  ),
                ),
                UiSizeBox.gapHorizontal(8.w),
                Container(
                  width: 20.w,
                  height: 20.w,
                  decoration: BoxDecoration(
                    color: CandlestickStyleType.classic.downColor,
                    borderRadius: BorderRadius.circular(4.w),
                  ),
                ),
              ],
            ),
            isChecked: widget.currentCandlestickStyle == CandlestickStyleType.classic,
          ),
          onTap: () {
            Navigator.of(context).pop(CandlestickStyleType.classic);
          },
        ),
        UiSizeBox.gapVertical(16.w),
        InkWell(
          borderRadius: BorderRadius.circular(8.w),
          child: ModeOptionItemWidget(
            titleWidget: context.text.trade_kline_candlestick_style_surf.toText2(context.ts.labelValue.sp14.w500.style),
            descWidget: Row(
              children: [
                Container(
                  width: 20.w,
                  height: 20.w,
                  decoration: BoxDecoration(
                    color: CandlestickStyleType.ignix.upColor,
                    borderRadius: BorderRadius.circular(4.w),
                  ),
                ),
                UiSizeBox.gapHorizontal(8.w),
                Container(
                  width: 20.w,
                  height: 20.w,
                  decoration: BoxDecoration(
                    color: CandlestickStyleType.ignix.downColor,
                    borderRadius: BorderRadius.circular(4.w),
                  ),
                ),
              ],
            ),
            isChecked: widget.currentCandlestickStyle == CandlestickStyleType.ignix,
          ),
          onTap: () {
            Navigator.of(context).pop(CandlestickStyleType.ignix);
          },
        )
      ],
    );
  }
}
