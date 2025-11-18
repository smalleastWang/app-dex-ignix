import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/image_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/core/utils/order_type_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/core/utils/position_type_utils.dart';
import 'package:ignix/core/utils/time_utils.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/widgets/empty_data_widget.dart';
import 'package:ignix/ui/common/widgets/price_text.dart';
import 'package:ignix/ui/trade/bottomsheet/update_open_order_limite_price/update_open_order_limite_price_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/update_open_order_tp_sl/update_open_order_tp_sl_bottom_sheet.dart';
import 'package:ignix/ui/trade_open_order/bloc/open_order_bloc.dart';
import 'package:ignix/ui/trade_open_order/bloc/open_order_event.dart';
import 'package:ignix/ui/trade_open_order/bloc/open_order_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TabOpenOrderScreen extends StatefulWidget {
  const TabOpenOrderScreen({super.key});

  @override
  State<StatefulWidget> createState() => _TabOpenOrderScreenState();
}

class _TabOpenOrderScreenState extends State<TabOpenOrderScreen> with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocListener<OpenOrderBloc, OpenOrderState>(
      listener: (context, state) {
        context.showToast(state.message, extra: state.message?.extra);
      },
      child: BlocBuilder<OpenOrderBloc, OpenOrderState>(
        builder: (context, state) {
          if (state.items.isEmpty) {
            return SizedBox(
              width: double.infinity,
              height: context.screenHeight / 2,
              child: EmptyDataWidget(
                emptyIcon: context.themeImgStyles.icTradeEmptyOpenOrder,
                emptyMessage: context.text.trade_empty_open_order,
              ),
            );
          }

          return ListView.separated(
            itemBuilder: (context, index) {
              return _buildItem(state.items[index]);
            },
            separatorBuilder: (context, index) {
              return Column(
                children: [
                  UiSizeBox.gapVertical(10.w),
                  Divider(color: context.themeColors.line, height: 1.w),
                  UiSizeBox.gapVertical(10.w),
                ],
              );
            },
            itemCount: state.items.length,
          );
        },
      ),
    );
  }

  Widget _buildItem(OpenOrderItemWrap order) {
    final orderItem = order.openOrderItem;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // 交易对 / 杠杆 / 保证金类型 / 时间
        Row(
          children: [
            "${orderItem.symbol ?? ""}/${orderItem.coinName ?? ""}".toText2(context.ts.labelValue.sp14.w600.style),
            UiSizeBox.gapHorizontal(8.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
              decoration: BoxDecoration(
                color:
                    OrderWayUtils.isLongByType(orderItem.orderWay) ? context.themeColors.main : context.themeColors.red,
                borderRadius: BorderRadius.circular(4.w),
              ),
              alignment: Alignment.center,
              child: "${NumberUtils.round(orderItem.leverage.ifNullOrEmpty("0"), precision: 1)}x"
                  .toText(ColorName.white, 12.sp, fontWeight: FontWeight.w400),
            ),
            UiSizeBox.gapHorizontal(4.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
              decoration:
                  BoxDecoration(color: context.themeColors.btnBgCancel, borderRadius: BorderRadius.circular(4.w)),
              alignment: Alignment.center,
              child: PositionTypeUtils.getTextForType(
                context,
                PositionTypeUtils.convert(orderItem.marginType),
              ).toText2(context.ts.labelValue.sp12.w500.style),
            ),
            Spacer(),
            TimeUtils.formatTimestamp(orderItem.createdAt).toText2(context.ts.label.sp10.w500.style),
          ],
        ),
        UiSizeBox.gapVertical(10.w),
        // Type / Direction
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  context.text.trade_open_order_type.toText2(context.ts.label.sp10.w500.style),
                  UiSizeBox.gapVertical(8.w),
                  orderItem.viewType.toText2(context.ts.labelValue.sp12.w500.style),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  context.text.trade_open_order_direction.toText2(context.ts.label.sp10.w500.style),
                  UiSizeBox.gapVertical(8.w),
                  OrderWayUtils.getTextFromOrderWayType(context, orderItem.orderWay)
                      .toText2(context.ts.labelValue.sp12.w500.style),
                ],
              ),
            ),
          ],
        ),
        UiSizeBox.gapVertical(10.w),
        // Size / Collateral / Ask Price
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  context.text.trade_open_order_size.toText2(context.ts.label.sp10.w500.style),
                  UiSizeBox.gapVertical(8.w),
                  "\$${orderItem.size}".toText2(context.ts.labelValue.sp12.w500.style),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  context.text.trade_open_order_collateral.toText2(context.ts.label.sp10.w500.style),
                  UiSizeBox.gapVertical(8.w),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      orderItem.coinLogo.ifNullOrEmpty("").toImage(width: 20.w, height: 20.w, fit: BoxFit.cover),
                      UiSizeBox.gapHorizontal(4.w),
                      PriceText(
                        orderItem.coinCode,
                        order.collateralForUi,
                        color: context.themeColors.labelValue,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        needDollarSymbol: true,
                        priceMode: PriceMode.balance,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  context.text.trade_open_order_ask_price.toText2(context.ts.label.sp10.w500.style),
                  UiSizeBox.gapVertical(8.w),
                  PriceText(
                    orderItem.pairId,
                    order.askPriceForUi,
                    color: context.themeColors.labelValue,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    priceMode: PriceMode.price,
                    enablePrecisionOptimization: true,
                  ),
                ],
              ),
            ),
          ],
        ),
        UiSizeBox.gapVertical(12.w),
        // Adjust Price / TP/SL / Limit Close
        SizedBox(
          height: 36.w,
          child: Row(
            children: [
              if (OrderTypeUtils.isLimit(OrderTypeUtils.convert(orderItem.orderType))) ...[
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      backgroundColor: context.themeColors.btnBgCancel,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.w)),
                    ),
                    onPressed: () {
                      UpdateOpenOrderLimitPriceBottomSheet.show(context, openOrderId: order.openOrderItem.id!);
                    },
                    child: context.text.trade_open_order_adjust_price.toText2(context.ts.labelValue.sp14.w600.style),
                  ),
                ),
                UiSizeBox.gapHorizontal(8.w),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      backgroundColor: context.themeColors.btnBgCancel,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.w)),
                    ),
                    onPressed: () {
                      UpdateOpenOrderTpSlBottomSheet.show(context, openOrderId: order.openOrderItem.id!);
                    },
                    child: context.text.trade_open_order_tpsl.toText2(context.ts.labelValue.sp14.w600.style),
                  ),
                ),
                UiSizeBox.gapHorizontal(8.w),
              ],
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    backgroundColor: context.themeColors.btnBgCancel,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.w)),
                  ),
                  onPressed: () {
                    context
                        .read<OpenOrderBloc>()
                        .add(OpenOrderEvent.cancel(orderItem.pairId!, orderItem.id!, orderItem.poolId!));
                  },
                  child: context.text.trade_open_order_cancel.toText2(context.ts.labelValue.sp14.w600.style),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
