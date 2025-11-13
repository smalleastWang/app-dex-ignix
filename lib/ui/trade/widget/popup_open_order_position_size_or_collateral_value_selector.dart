import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/utils/open_order_type_utils.dart';
import 'package:iginx/ui/common/shared/ui_popup.dart';
import 'package:iginx/ui/trade/widget/popup_option_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PopupOpenOrderPositionSizeOrCollateralValueSelector {
  PopupOpenOrderPositionSizeOrCollateralValueSelector._();

  static Future<OpenOrderType?> show(
    BuildContext context,
    GlobalKey targetKey,
    OpenOrderType openOrderType, {
    double? width,
    bool isSimple = false,
    PopupPosition position = PopupPosition.auto,
  }) {
    return UiPopup.show<OpenOrderType?>(
      position: position,
      context: context,
      targetKey: targetKey,
      height: 88.w,
      width: width ?? 150.w,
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
                title: (isSimple
                    ? context.text.trade_open_order_type_position_size_simple
                    : context.text.trade_open_order_type_position_size),
                isChecked: OpenOrderTypeUtils.isPositionSize(openOrderType),
              ),
              onTap: () {
                UiPopup.completeAndDismiss(OpenOrderType.positionSize);
                UiPopup.dismiss();
              },
            ),
            InkWell(
              borderRadius: BorderRadius.circular(8.w),
              child: PopupOptionItemWidget(
                title: (isSimple
                    ? context.text.trade_open_order_type_collateral_simple
                    : context.text.trade_open_order_type_collateral),
                isChecked: OpenOrderTypeUtils.isCollateral(openOrderType),
              ),
              onTap: () {
                UiPopup.completeAndDismiss(OpenOrderType.collateral);
                UiPopup.dismiss();
              },
            )
          ],
        ),
      ),
    );
  }
}
