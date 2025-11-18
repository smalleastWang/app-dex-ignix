import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/utils/order_type_utils.dart';
import 'package:ignix/ui/common/shared/ui_popup.dart';
import 'package:ignix/ui/trade/bloc/trade_bloc.dart';
import 'package:ignix/ui/trade/bloc/trade_event.dart';
import 'package:ignix/ui/trade/widget/popup_option_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PopupLimitMarketSelector {
  PopupLimitMarketSelector._();

  static void show(BuildContext context, GlobalKey targetKey, OrderType orderType) {
    UiPopup.show(
      context: context,
      targetKey: targetKey,
      height: 88.w,
      width: 112.w,
      child: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: context.themeColors.popupBg,
          borderRadius: BorderRadius.circular(12.w),
          border: Border.all(color: context.themeColors.popupBorder, width: 1.w),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(8.w),
              child: PopupOptionItemWidget(
                title: context.text.trade_order_market_order,
                isChecked: OrderTypeUtils.isMarket(orderType),
              ),
              onTap: () {
                context.read<TradeBloc>().add(TradeEvent.updateOrderType(OrderType.market));
                UiPopup.dismiss();
              },
            ),
            InkWell(
              borderRadius: BorderRadius.circular(8.w),
              child: PopupOptionItemWidget(
                title: context.text.trade_order_limit_order,
                isChecked: OrderTypeUtils.isLimit(orderType),
              ),
              onTap: () {
                context.read<TradeBloc>().add(TradeEvent.updateOrderType(OrderType.limit));
                UiPopup.dismiss();
              },
            )
          ],
        ),
      ),
    );
  }
}
