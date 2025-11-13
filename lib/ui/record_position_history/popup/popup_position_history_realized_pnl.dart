import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/domain/user/entities/position_history_item.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_popup.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/widgets/price_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PopupPositionHistoryRealizedPnl {
  PopupPositionHistoryRealizedPnl._();

  static void show(BuildContext context, GlobalKey targetKey, PositionHistoryItem positionHistoryItem) {
    UiPopup.show(
      context: context,
      targetKey: targetKey,
      height: 70.w,
      width: 150.w,
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: context.themeColors.bgPositionHistoryRealizedPnl,
          borderRadius: BorderRadius.circular(5.w),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            context.text.trade_position_history_realized_pnl_popup_title
                .toText2(context.ts.textPositionHistoryRealizedPnl.sp10.w500.style),
            UiSizeBox.gapVertical(8.w),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                "${positionHistoryItem.makerCoinName}:"
                    .toText2(context.ts.textPositionHistoryRealizedPnl.sp10.w500.style),
                NumberUtils.isZero(positionHistoryItem.makerCoinPnl)
                    ? "--".toText(
                        NumberUtils.isZero(positionHistoryItem.makerCoinPnl)
                            ? ColorName.white
                            : NumberUtils.isGreaterOrEqualToZero(positionHistoryItem.makerCoinPnl)
                                ? context.themeColors.main
                                : context.themeColors.red,
                        12.sp,
                        fontWeight: FontWeight.w600,
                      )
                    : PriceText(
                        positionHistoryItem.makerCoin,
                        positionHistoryItem.makerCoinPnl,
                        priceMode: PriceMode.price,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: NumberUtils.isZero(positionHistoryItem.makerCoinPnl)
                            ? ColorName.white
                            : NumberUtils.isGreaterOrEqualToZero(positionHistoryItem.makerCoinPnl)
                                ? context.themeColors.main
                                : context.themeColors.red,
                        needDollarSymbol: true,
                      ),
              ],
            ),
            if (positionHistoryItem.makerCoinName != positionHistoryItem.coinName) ...[
              UiSizeBox.gapVertical(8.w),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  "${positionHistoryItem.coinName}:".toText2(context.ts.textPositionHistoryRealizedPnl.sp10.w500.style),
                  NumberUtils.isZero(positionHistoryItem.realizePnl)
                      ? "--".toText(
                          NumberUtils.isZero(positionHistoryItem.realizePnl)
                              ? ColorName.white
                              : NumberUtils.isGreaterOrEqualToZero(positionHistoryItem.realizePnl)
                                  ? context.themeColors.main
                                  : context.themeColors.red,
                          12.sp,
                          fontWeight: FontWeight.w600,
                        )
                      : PriceText(
                          positionHistoryItem.coinCode,
                          positionHistoryItem.realizePnl,
                          priceMode: PriceMode.balance,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: NumberUtils.isZero(positionHistoryItem.realizePnl)
                              ? ColorName.white
                              : NumberUtils.isGreaterOrEqualToZero(positionHistoryItem.realizePnl)
                                  ? context.themeColors.main
                                  : context.themeColors.red,
                          needDollarSymbol: true,
                        ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
