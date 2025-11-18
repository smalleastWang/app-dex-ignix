import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/tpsl_type_utils.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_popup.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/trade/widget/popup_option_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PopupPricePnlSelector {
  PopupPricePnlSelector._();

  static Future<TpSlType?> show(BuildContext context, GlobalKey targetKey, TpSlType tpslType) {
    return UiPopup.show<TpSlType?>(
      context: context,
      targetKey: targetKey,
      height: 88.w,
      width: 112.w,
      child: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: context.themeColors.popupBg,
          borderRadius: BorderRadius.circular(12.w),
          border: Border.all(color: context.themeColors.popupBorder, width: 0.5.w),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(8.w),
              child: PopupOptionItemWidget(
                title: context.text.trade_basic_mode_price,
                isChecked: TpSlTypeUtils.isPrice(tpslType),
              ),
              onTap: () {
                UiPopup.completeAndDismiss(TpSlType.price);
              },
            ),
            InkWell(
              borderRadius: BorderRadius.circular(8.w),
              child: PopupOptionItemWidget(
                title: context.text.trade_basic_mode_pnl,
                isChecked: TpSlTypeUtils.isPnl(tpslType),
              ),
              onTap: () {
                UiPopup.completeAndDismiss(TpSlType.pnl);
              },
            )
          ],
        ),
      ),
    );
  }
}
