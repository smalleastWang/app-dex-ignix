import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/trade/bloc/trade_bloc.dart';
import 'package:ignix/ui/trade/bloc/trade_event.dart';
import 'package:ignix/ui/trade/bloc/trade_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingsBottomSheet extends StatefulWidget {
  static void show(BuildContext context) {
    UiBottomSheet.showBottomSheet(
      context: context,
      title: context.text.trade_settings,
      child: BlocProvider.value(
        value: context.read<TradeBloc>(),
        child: SettingsBottomSheet(),
      ),
      fixedHeight: 404.w,
    );
  }

  const SettingsBottomSheet({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsBottomSheetState();
}

class _SettingsBottomSheetState extends State<SettingsBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TradeBloc, TradeState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// leverage settings
            context.text.trade_leverage_settings.toText2(context.ts.label.sp12.w500.style),
            UiSizeBox.gapVertical(24.w),

            /// max leverage change alert
            InkWell(
              onTap: () {
                context.read<TradeBloc>().add(TradeEvent.toggleMaxLeverageChangeAlert());
              },
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: context.text.trade_adjust_leverage_max_leverage_change_alert
                            .toText2(context.ts.labelValue.sp14.w500.style, textAlign: TextAlign.left),
                      ),
                      (state.uiNeedShowParams?.isEnableMaxLeverageChangeAlert ?? false
                              ? Assets.images_icons_ic_switch_on
                              : Assets.images_icons_ic_switch_off)
                          .svg(
                        width: 29.w,
                        height: 16.w,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                  UiSizeBox.gapVertical(12.w),
                  context.text.trade_adjust_leverage_max_leverage_change_alert_tips.toText2(
                    context.ts.label.sp12.w500.height(1.2).style,
                    overflow: TextOverflow.visible,
                    textAlign: TextAlign.left,
                  ),
                ],
              ),
            ),
            UiSizeBox.gapVertical(24.w),

            /// max leverage change alert
            InkWell(
              onTap: () {
                context.read<TradeBloc>().add(TradeEvent.toggleUseAutoSwitchToMaxLeverage());
              },
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: context.text.trade_adjust_leverage_use_auto_switch_to_max_leverage
                            .toText2(context.ts.labelValue.sp14.w500.style, textAlign: TextAlign.left),
                      ),
                      (state.uiNeedShowParams?.isUseAutoSwitchToMaxLeverage ?? false
                              ? Assets.images_icons_ic_switch_on
                              : Assets.images_icons_ic_switch_off)
                          .svg(
                        width: 29.w,
                        height: 16.w,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                  UiSizeBox.gapVertical(12.w),
                  context.text.trade_adjust_leverage_use_auto_switch_to_max_leverage_tips.toText2(
                    context.ts.label.sp12.w500.height(1.2).style,
                    overflow: TextOverflow.visible,
                    textAlign: TextAlign.left,
                  ),
                ],
              ),
            ),

            UiSizeBox.gapVertical(24.w),
            Divider(color: context.themeColors.divider, height: 0.5.w),
            UiSizeBox.gapVertical(24.w),

            /// order settings
            context.text.trade_order_settings.toText2(context.ts.label.sp12.w500.style),
            UiSizeBox.gapVertical(24.w),

            /// orders confirm
            InkWell(
              onTap: () {
                context.read<TradeBloc>().add(TradeEvent.toggleShowOrderConfirm());
              },
              child: Row(
                children: [
                  Expanded(
                    child: context.text.trade_settings_orders_confirm
                        .toText2(context.ts.labelValue.sp14.w500.style, textAlign: TextAlign.left),
                  ),
                  (state.uiNeedShowParams?.isShowOrderConfirm ?? false
                          ? Assets.images_icons_ic_switch_on
                          : Assets.images_icons_ic_switch_off)
                      .svg(
                    width: 29.w,
                    height: 16.w,
                    fit: BoxFit.cover,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
