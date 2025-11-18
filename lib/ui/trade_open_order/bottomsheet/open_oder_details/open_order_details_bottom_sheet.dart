import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/image_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/core/utils/order_type_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/core/utils/time_utils.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/widgets/price_text.dart';
import 'package:ignix/ui/trade/bottomsheet/update_open_order_tp_sl/update_open_order_tp_sl_bottom_sheet.dart';
import 'package:ignix/ui/trade_open_order/bottomsheet/open_oder_details/open_order_detail_bloc.dart';
import 'package:ignix/ui/trade_open_order/bottomsheet/open_oder_details/open_order_detail_event.dart';
import 'package:ignix/ui/trade_open_order/bottomsheet/open_oder_details/open_order_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toastification/toastification.dart';

class OpenOrderDetailsBottomSheet extends StatefulWidget {
  static void show(BuildContext context, String openOrderId) {
    UiBottomSheet.showBottomSheet(
      context: context,
      title: context.text.trade_open_order_details,
      child: OpenOrderDetailsBottomSheet(openOrderId: openOrderId),
      maxHeightFactor: 0.5,
    );
  }

  final String openOrderId;

  const OpenOrderDetailsBottomSheet({super.key, required this.openOrderId});

  @override
  State<StatefulWidget> createState() => _OpenOrderDetailsBottomSheetState();
}

class _OpenOrderDetailsBottomSheetState extends State<OpenOrderDetailsBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider<OpenOrderDetailBloc>(
      create: (_) => getIt<OpenOrderDetailBloc>()..add(OpenOrderDetailEvent.initialize(widget.openOrderId)),
      child: BlocListener<OpenOrderDetailBloc, OpenOrderDetailState>(
        listener: (context, state) {
          if (state is! Loaded) return;

          if (state.updateTpSlSuccess == true) {
            toastification.show(
              context: context,
              type: ToastificationType.success,
              style: ToastificationStyle.flatColored,
              title: Text(context.text.trade_success_update_tp_sl),
              alignment: Alignment.topCenter,
              autoCloseDuration: const Duration(seconds: 4),
              borderRadius: BorderRadius.circular(12.0),
            );
          } else if (state.closeOpenOrderSuccess == true) {
            toastification.show(
              context: context,
              type: ToastificationType.success,
              style: ToastificationStyle.flatColored,
              title: Text(context.text.trade_open_order_success_cancel_order),
              alignment: Alignment.topCenter,
              autoCloseDuration: const Duration(seconds: 4),
              borderRadius: BorderRadius.circular(12.0),
            );
            Navigator.of(context).pop();
          } else if (state.errorMessage.isNotEmpty()) {
            toastification.show(
              context: context,
              type: ToastificationType.error,
              style: ToastificationStyle.flatColored,
              title: Text(state.errorMessage!),
              alignment: Alignment.topCenter,
              autoCloseDuration: const Duration(seconds: 4),
              borderRadius: BorderRadius.circular(12.0),
            );
          }
        },
        child: BlocBuilder<OpenOrderDetailBloc, OpenOrderDetailState>(
          builder: (context, state) {
            if (state is Initial) {
              return Center(child: CircularProgressIndicator());
            }

            final currentState = state as Loaded;
            final openOrderItem = currentState.openOrderItem;

            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    openOrderItem.pairLogo.ifNullOrEmpty("").toImage(width: 28.w, height: 28.w, fit: BoxFit.cover),
                    UiSizeBox.gapHorizontal(8.w),
                    "${openOrderItem.symbol}/${openOrderItem.coinName}"
                        .toText(ColorName.white, 16.sp, fontWeight: FontWeight.w500),
                    UiSizeBox.gapHorizontal(4.w),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
                      decoration: BoxDecoration(
                        color: OrderWayUtils.isLongByType(openOrderItem.orderWay) ? ColorName.main : ColorName.red,
                        borderRadius: BorderRadius.circular(8.w),
                      ),
                      alignment: Alignment.center,
                      child: "${openOrderItem.leverage.ifNullOrEmpty("0")}x"
                          .toText(ColorName.white, 12.sp, fontWeight: FontWeight.w400),
                    ),
                    Spacer(),
                    TimeUtils.formatTimestamp(openOrderItem.createdAt)
                        .toText(context.colorScheme.onSecondary, 12.sp, fontWeight: FontWeight.w400),
                  ],
                ),
                UiSizeBox.gapVertical(16.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    context.text.trade_open_order_details_type
                        .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                    context.text.trade_open_order_details_direction
                        .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                  ],
                ),
                UiSizeBox.gapVertical(8.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    openOrderItem.viewType.ifNullOrEmpty("").toText(
                          ColorName.white,
                          14.sp,
                          fontWeight: FontWeight.w500,
                        ),
                    (OrderWayUtils.isLongByType(openOrderItem.orderWay)
                            ? context.text.trade_open_order_details_open_long
                            : context.text.trade_open_order_details_open_short)
                        .toText(
                      ColorName.white,
                      14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
                UiSizeBox.gapVertical(16.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    context.text.trade_open_order_details_size
                        .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                    context.text.trade_open_order_details_collateral
                        .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                  ],
                ),
                UiSizeBox.gapVertical(8.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    PriceText(
                      openOrderItem.coinCode,
                      openOrderItem.size,
                      color: ColorName.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      needDollarSymbol: true,
                      enablePrecisionOptimization: true,
                      priceMode: PriceMode.balance,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (currentState.collateralForUi != "--") ...[
                          openOrderItem.coinLogo
                              .ifNullOrEmpty("")
                              .toImage(width: 20.w, height: 20.w, fit: BoxFit.cover),
                          UiSizeBox.gapHorizontal(4.w),
                        ],
                        PriceText(
                          openOrderItem.coinCode,
                          currentState.collateralForUi,
                          color: ColorName.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          priceMode: PriceMode.balance,
                        ),
                      ],
                    ),
                  ],
                ),
                UiSizeBox.gapVertical(16.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    context.text.trade_open_order_details_ask_price
                        .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                    context.text.trade_open_order_details_tp_sl
                        .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                  ],
                ),
                UiSizeBox.gapVertical(8.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    PriceText(
                      openOrderItem.pairId,
                      currentState.askPriceForUi,
                      color: ColorName.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      priceMode: PriceMode.price,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (OrderTypeUtils.isLimit(OrderTypeUtils.convert(openOrderItem.orderType)) ||
                            OrderTypeUtils.isMarket(OrderTypeUtils.convert(openOrderItem.orderType))) ...[
                          InkWell(
                            child: Assets.images_icons_ic_edit.svg(
                              width: 16.w,
                              height: 16.w,
                              fit: BoxFit.cover,
                              colorFilter: ColorFilter.mode(ColorName.white, BlendMode.srcIn),
                            ),
                            onTap: () {
                              UpdateOpenOrderTpSlBottomSheet.show(context, openOrderId: openOrderItem.id);
                            },
                          ),
                          UiSizeBox.gapHorizontal(4.w),
                        ],
                        if (!NumberUtils.isZero(openOrderItem.tpPrice) ||
                            !NumberUtils.isZero(openOrderItem.slPrice)) ...[
                          PriceText(
                            openOrderItem.pairId,
                            openOrderItem.tpPrice,
                            color: ColorName.main,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            enablePrecisionOptimization: true,
                            priceMode: PriceMode.price,
                          ),
                          UiSizeBox.gapHorizontal(1.w),
                          "/".toText(ColorName.white, 12.sp, fontWeight: FontWeight.w500),
                          UiSizeBox.gapHorizontal(1.w),
                          PriceText(
                            openOrderItem.pairId,
                            openOrderItem.slPrice,
                            color: ColorName.red,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            enablePrecisionOptimization: true,
                            priceMode: PriceMode.price,
                          ),
                        ] else ...[
                          "--".toText(ColorName.white, 12.sp, fontWeight: FontWeight.w500),
                        ]
                      ],
                    )
                  ],
                ),
                Spacer(),
                SizedBox(
                  height: 42.w,
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorName.ff242424,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                      textStyle: UiText.textStyle(ColorName.white, 14.sp, fontWeight: FontWeight.w600),
                    ),
                    onPressed: () {
                      context.read<OpenOrderDetailBloc>().add(OpenOrderDetailEvent.closeOpenOrder());
                    },
                    child: Text(context.text.trade_open_order_details_cancel),
                  ),
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
