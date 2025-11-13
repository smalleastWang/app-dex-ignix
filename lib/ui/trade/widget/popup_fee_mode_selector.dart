import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/utils/fee_mode_utils.dart';
import 'package:iginx/core/utils/order_type_utils.dart';
import 'package:iginx/ui/common/shared/ui_popup.dart';
import 'package:iginx/ui/trade/bloc/trade_bloc.dart';
import 'package:iginx/ui/trade/bloc/trade_event.dart';
import 'package:iginx/ui/trade/widget/popup_option_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PopupFeeModeSelector {
  PopupFeeModeSelector._();

  static void show(BuildContext context, GlobalKey targetKey, FeeMode feeMode) {
    UiPopup.show(
      context: context,
      targetKey: targetKey,
      height: 88.w,
      width: 112.w,
      child: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: context.themeColors.popupBg,
          borderRadius: BorderRadius.circular(8.w),
          border: Border.all(color: context.themeColors.popupBorder, width: 0.5.w),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(8.w),
              child: PopupOptionItemWidget(
                title: context.text.fee_mode_pnl,
                isChecked: FeeModeUtils.isProfitShare(feeMode),
              ),
              onTap: () {
                context.read<TradeBloc>().add(TradeEvent.updateFeeMode(FeeMode.profitShare));
                UiPopup.dismiss();
              },
            ),
            InkWell(
              borderRadius: BorderRadius.circular(8.w),
              child: PopupOptionItemWidget(
                title: context.text.fee_mode_flat,
                isChecked: FeeModeUtils.isFlat(feeMode),
              ),
              onTap: () {
                context.read<TradeBloc>().add(TradeEvent.updateFeeMode(FeeMode.flat));
                UiPopup.dismiss();
              },
            )
          ],
        ),
      ),
    );
  }
}
