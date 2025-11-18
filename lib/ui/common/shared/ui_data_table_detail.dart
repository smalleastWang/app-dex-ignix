import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/domain/public/entities/public_rank_contest_item.dart';
import 'package:ignix/domain/public/entities/public_rank_position_item.dart';
import 'package:ignix/domain/public/entities/public_rank_trade_item.dart';
import 'package:ignix/domain/public/entities/public_trade_item.dart';
import 'package:ignix/ui/common/shared/ui_button.dart';
import 'package:ignix/ui/common/shared/ui_layer_date_cell.dart';
import 'package:ignix/ui/common/shared/ui_show_modal_bottom_sheet.dart';
import 'package:ignix/ui/common/utils/string_utils.dart';
import 'package:ignix/ui/common/widgets/price_text.dart';
import 'package:ignix/ui/trade/dialog/roi_calculator_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class UiDataTableDetail {
  UiDataTableDetail();

  static void show<T>(
    BuildContext context,
    String strTitle,
    T t,
    int index,
    List<String> columns,
  ) {
    return UiDataTableDetail()._show(context, strTitle, t, index, columns, 3);
  }

  void _show<T>(
    BuildContext context,
    String strTitle,
    T t,
    int index,
    List<String> titles,
    int crossAxisCount,
  ) {
    return UiShowModalBottomSheet.show(
      context,
      height: 210.w + (titles.length / crossAxisCount).toDouble().ceil() * 38.w + 35.w,
      title: strTitle,
      centerWidget: _bulidCenterWidget(context, t, index, titles, crossAxisCount),
      bottomWidget: UiButton.btnOfStyle1(
        context,
        title: context.text.settings_cancel,
        backgroundColor: context.colorScheme.primary,
        onPressed: () => context.pop(),
      ),
    );
  }

  Widget _bulidCenterWidget<T>(
    BuildContext context,
    T item,
    int index,
    List<String> titles,
    int crossAxisCount,
  ) {
    if (item is PublicRankTradeItem) {
      return SizedBox(
        height: (titles.length / crossAxisCount).toDouble().ceil() * 38.w + 35.w,
        child: UiLayerDateCell.layerCardOfDataCell(
          context: context,
          width: context.screenWidth,
          isHiddenBox: true,
          padding: EdgeInsets.zero,
          crossAxisCount: crossAxisCount,
          list: [
            SurfCardDataRow(
              title: titles[0],
              titleValue: "$index / ${item.userName}",
            ),
            SurfCardDataRow(
              title: titles[1],
              logo: item.pairLogo,
              coinName: item.symbol,
              orderWay: OrderWayUtils.convert(item.orderWay),
            ),
            SurfCardDataRow(
              title: titles[2],
              titleValue: item.leverage?.formattedEndX,
            ),
            SurfCardDataRow(
              title: titles[3],
              pairId: item.pairId,
              titleValue: item.doneSize,
              needDollarSymbol: true,
            ),
            SurfCardDataRow(
              title: titles[4],
              logo: item.coinLogo,
              pairId: item.pairId,
              titleValue: item.doneVol,
            ),
            SurfCardDataRow(
              title: titles[5],
              pairId: item.pairId,
              titleValue: item.entryPrice,
              priceTitleMode: PriceMode.price,
            ),
            SurfCardDataRow(
              title: titles[6],
              pairId: item.pairId,
              titleValue: item.donePrice,
              priceTitleMode: PriceMode.price,
            ),
            SurfCardDataRow(
              title: titles[7],
              titleValue: item.donePnl.formattedAdd,
            ),
            SurfCardDataRow(
              title: titles[8],
              titleValue: item.roe.formattedOfPercent,
            ),
          ],
        ),
      );
    } else if (item is PublicTradeItem) {
      return SizedBox(
        height: (titles.length / crossAxisCount).toDouble().ceil() * 38.w + 35.w,
        child: UiLayerDateCell.layerCardOfDataCell(
          context: context,
          width: context.screenWidth,
          isHiddenBox: true,
          padding: EdgeInsets.zero,
          crossAxisCount: 3,
          list: [
            SurfCardDataRow(
              title: titles[0],
              titleValue: item.userName,
            ),
            SurfCardDataRow(
              title: titles[1],
              logo: item.pairLogo,
              coinName: item.symbol,
              orderWay: OrderWayUtils.convert(item.orderWay),
            ),
            SurfCardDataRow(
              title: titles[2],
              titleValue: item.leverage.formattedEndX,
            ),
            SurfCardDataRow(
              title: titles[3],
              pairId: item.pairId,
              titleValue: item.doneSize,
            ),
            SurfCardDataRow(
              title: titles[4],
              logo: item.coinLogo,
              pairId: item.pairId,
              titleValue: item.doneVol,
            ),
            SurfCardDataRow(
              title: titles[5],
              pairId: item.pairId,
              titleValue: item.entryPrice,
              priceTitleMode: PriceMode.price,
            ),
            SurfCardDataRow(
              title: titles[6],
              pairId: item.pairId,
              titleValue: item.donePrice,
              priceTitleMode: PriceMode.price,
            ),
            SurfCardDataRow(
              title: titles[7],
              titleValue: item.donePnlUsd.formattedAdd,
              isTip: item.feeMode == 2 && item.donePnlUsd.toDouble > 0,
              onTip: () => RoiCalculatorDialog.show(
                context,
                coinName: item.coinName!,
                symbolName: item.symbol!,
              ),
            ),
            SurfCardDataRow(
              title: titles[8],
              titleValue: item.donePnlUsd.calculatePnlPercentage(item.doneVolUsd),
            ),
          ],
        ),
      );
    } else if (item is PublicRankPositionItem) {
      return SizedBox(
        height: (titles.length / crossAxisCount).toDouble().ceil() * 38.w + 35.w,
        child: UiLayerDateCell.layerCardOfDataCell(
          context: context,
          width: context.screenWidth,
          isHiddenBox: true,
          padding: EdgeInsets.zero,
          crossAxisCount: 3,
          list: [
            SurfCardDataRow(
              title: titles[0],
              titleValue: "$index",
            ),
            SurfCardDataRow(
              title: titles[1],
              titleValue: item.userName,
            ),
            SurfCardDataRow(
              title: titles[2],
              titleValue: item.leverage.formattedEndX,
            ),
            SurfCardDataRow(
              title: titles[3],
              logo: item.pairLogo,
              coinName: item.symbol,
              orderWay: OrderWayUtils.convert(item.side),
            ),
            SurfCardDataRow(
              title: titles[4],
              pairId: item.pairId,
              needDollarSymbol: true,
              titleValue: item.openMaxSize,
            ),
            SurfCardDataRow(
              title: titles[5],
              pairId: item.pairId,
              titleValue: item.entryPrice,
              priceTitleMode: PriceMode.price,
            ),
            SurfCardDataRow(
              title: titles[6],
              pairId: item.pairId,
              titleValue: item.exitPrice,
              priceTitleMode: PriceMode.price,
            ),
            SurfCardDataRow(
              title: titles[7],
              titleValue: item.realizePnlUsd.formattedAdd$,
            ),
            SurfCardDataRow(
              title: titles[8],
              titleValue: item.roe.formattedOfPercent,
            ),
          ],
        ),
      );
    } else if (item is PublicRankContestItem) {
      return SizedBox(
        height: (titles.length / crossAxisCount).toDouble().ceil() * 38.w + 35.w,
        child: UiLayerDateCell.layerCardOfDataCell(
          context: context,
          width: context.screenWidth,
          isHiddenBox: true,
          padding: EdgeInsets.zero,
          crossAxisCount: 3,
          list: [
            SurfCardDataRow(
              title: titles[0],
              titleValue: "$index",
            ),
            SurfCardDataRow(
              title: titles[1],
              titleValue: item.userName,
            ),
            SurfCardDataRow(
              title: titles[2],
              titleValue: item.leverage.formattedEndX,
            ),
            SurfCardDataRow(
              title: titles[3],
              logo: item.pairLogo,
              coinName: item.symbol,
              orderWay: OrderWayUtils.convert(item.side),
            ),
            SurfCardDataRow(
              title: titles[4],
              pairId: item.pairId,
              needDollarSymbol: true,
              titleValue: item.openMaxSize,
            ),
            SurfCardDataRow(
              title: titles[5],
              pairId: item.pairId,
              priceTitleMode: PriceMode.price,
              titleValue: item.entryPrice,
            ),
            SurfCardDataRow(
              title: titles[6],
              pairId: item.pairId,
              priceTitleMode: PriceMode.price,
              titleValue: item.exitPrice,
            ),
            SurfCardDataRow(
              title: titles[7],
              titleValue: item.realizePnlUsd.formattedAdd$,
            ),
            SurfCardDataRow(
              title: titles[8],
              titleValue: item.roe.formattedOfPercent,
            ),
          ],
        ),
      );
    }
    return SizedBox.shrink();
  }
}
