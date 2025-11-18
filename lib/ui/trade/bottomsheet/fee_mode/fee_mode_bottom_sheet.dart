import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/fee_mode_utils.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/trade/bloc/trade_bloc.dart';
import 'package:ignix/ui/trade/bloc/trade_event.dart';
import 'package:ignix/ui/trade/widget/mode_option_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FeeModeBottomSheet extends StatefulWidget {
  static void show(BuildContext context) {
    UiBottomSheet.showBottomSheet(
      context: context,
      title: context.text.trade_settings_fee_mode,
      child: BlocProvider.value(
        value: context.read<TradeBloc>(),
        child: FeeModeBottomSheet(),
      ),
      fixedHeight: 290.w,
    );
  }

  const FeeModeBottomSheet({super.key});

  @override
  State<StatefulWidget> createState() => _FeeModeBottomSheetState();
}

class _FeeModeBottomSheetState extends State<FeeModeBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(8.w),
          child: ModeOptionItemWidget(
            titleWidget: Row(
              children: [
                context.text.trade_settings_fee_mode_tips_profit_share_title_1
                    .toText2(context.ts.labelValue.sp14.w500.style),
                UiSizeBox.gapHorizontal(8.w),
                Container(
                  padding: EdgeInsets.all(2.w),
                  decoration: BoxDecoration(
                    color: context.themeColors.main,
                    borderRadius: BorderRadius.circular(2.w),
                  ),
                  child: context.text.trade_settings_fee_mode_tips_profit_share_title_2
                      .toText(ColorName.white, 10.sp, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            desc: context.text.trade_settings_fee_mode_tips_profit_share_desc,
            isChecked: FeeModeUtils.isProfitShare(context.read<TradeBloc>().state.userEnterOrderParams?.feeMode),
          ),
          onTap: () {
            context.read<TradeBloc>().add(TradeEvent.updateFeeMode(FeeMode.profitShare));
            Navigator.of(context).pop();
          },
        ),
        UiSizeBox.gapVertical(16.w),
        InkWell(
          borderRadius: BorderRadius.circular(8.w),
          child: ModeOptionItemWidget(
            title: context.text.trade_settings_fee_mode_tips_flat_fee_title,
            desc: context.text.trade_settings_fee_mode_tips_flat_fee_desc,
            isChecked: FeeModeUtils.isFlat(context.read<TradeBloc>().state.userEnterOrderParams?.feeMode),
          ),
          onTap: () {
            context.read<TradeBloc>().add(TradeEvent.updateFeeMode(FeeMode.flat));
            Navigator.of(context).pop();
          },
        )
      ],
    );
  }
}
