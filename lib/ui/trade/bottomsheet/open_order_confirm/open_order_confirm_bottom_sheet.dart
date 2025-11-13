import 'package:iginx/core/constants.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/image_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/core/utils/open_order_type_utils.dart';
import 'package:iginx/core/utils/order_type_utils.dart';
import 'package:iginx/core/utils/order_way_utils.dart';
import 'package:iginx/core/utils/position_type_utils.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_bottom_sheet.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/widgets/debounced_elevated_button.dart';
import 'package:iginx/ui/common/widgets/network_latency_check_mixin.dart';
import 'package:iginx/ui/common/widgets/price_text.dart';
import 'package:iginx/ui/trade/bloc/trade_bloc.dart';
import 'package:iginx/ui/trade/bloc/trade_event.dart';
import 'package:iginx/ui/trade/bloc/trade_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OpenOrderConfirmBottomSheet extends StatefulWidget {
  static void show(
    BuildContext context,
    OrderWay orderWay,
  ) {
    UiBottomSheet.showBottomSheet(
      context: context,
      title: context.text.trade_open_order_confirm,
      child: BlocProvider.value(
        value: context.read<TradeBloc>(),
        child: OpenOrderConfirmBottomSheet(orderWay: orderWay),
      ),
      maxHeightFactor: 0.5,
    );
  }

  final OrderWay orderWay;

  const OpenOrderConfirmBottomSheet({super.key, required this.orderWay});

  @override
  State<StatefulWidget> createState() => _OpenOrderConfirmBottomSheetState();
}

class _OpenOrderConfirmBottomSheetState extends State<OpenOrderConfirmBottomSheet> with NetworkLatencyCheckMixin {
  bool isDontShowAgainChecked = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<TradeBloc, TradeState>(
      listener: (context, state) {
        if (state.message?.isError == false) {
          Navigator.of(context).pop();
        }
      },
      child: BlocBuilder<TradeBloc, TradeState>(
        builder: (context, state) {
          return SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    (state.uiNeedShowParams?.pairInfo?.baseTokenLogo).toImage(width: 24.w, height: 24.w),
                    UiSizeBox.gapHorizontal(8.w),
                    ("${state.uiNeedShowParams?.pairInfo?.baseToken ?? ""}/${state.uiNeedShowParams?.pairInfo?.quoteToken ?? ""}")
                        .toText2(
                      context.ts.label.sp14.w600.style,
                    ),
                    UiSizeBox.gapHorizontal(8.w),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
                      decoration: BoxDecoration(
                        color:
                            OrderWayUtils.isLong(widget.orderWay) ? context.themeColors.main : context.themeColors.red,
                        borderRadius: BorderRadius.circular(2.w),
                      ),
                      alignment: Alignment.center,
                      child:
                          "${NumberUtils.round(state.userEnterOrderParams?.leverage ?? TradeConfigConstants.defaultLeverage, precision: 1)}x"
                              .toText(
                        ColorName.white,
                        12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    UiSizeBox.gapHorizontal(8.w),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
                      decoration: BoxDecoration(
                        color: context.themeColors.btnBgCancel,
                        borderRadius: BorderRadius.circular(2.w),
                      ),
                      alignment: Alignment.center,
                      child: PositionTypeUtils.getTextForType(
                              context, state.userEnterOrderParams?.positionType ?? PositionType.cross)
                          .toText2(
                        context.ts.labelValue.sp12.w500.style,
                      ),
                    ),
                  ],
                ),
                UiSizeBox.gapVertical(12.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    context.text.trade_basic_mode_position_size.toText2(context.ts.label.sp12.w500.style),
                    PriceText(
                      state.userEnterOrderParams?.collateralCoin?.coinCode ?? "",
                      OpenOrderTypeUtils.isCollateral(
                              state.userEnterOrderParams?.openOrderType ?? OpenOrderType.collateral)
                          ? NumberUtils.multiply(
                              state.userEnterOrderParams?.collateralAmountOfU ?? "0",
                              state.userEnterOrderParams?.leverage?.toString() ??
                                  TradeConfigConstants.defaultLeverage.toString(),
                            )
                          : state.userEnterOrderParams?.collateralAmountOfU ?? "0",
                      needDollarSymbol: true,
                      color: context.themeColors.labelValue,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      priceMode: PriceMode.balance,
                    ),
                  ],
                ),
                UiSizeBox.gapVertical(14.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    "${context.text.trade_entry_price}(USDT)".toText2(context.ts.label.sp12.w500.style),
                    PriceText(
                      state.uiNeedShowParams?.pairInfo?.pairId,
                      OrderTypeUtils.isMarket(state.userEnterOrderParams?.orderType ?? OrderType.market)
                          ? state.uiNeedShowParams?.pairInfo?.tradePairPrice?.price
                          : NumberUtils.clearNumberComma(state.userEnterOrderParams?.limitOrderPrice ?? ""),
                      needDollarSymbol: false,
                      color: context.themeColors.labelValue,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      priceMode: PriceMode.price,
                    ),
                  ],
                ),
                UiSizeBox.gapVertical(14.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    context.text.trade_open_order_details_type.toText2(context.ts.label.sp12.w500.style),
                    OrderTypeUtils.getTextForType(context, state.userEnterOrderParams?.orderType ?? OrderType.market)
                        .toText2(context.ts.labelValue.sp12.w500.style),
                  ],
                ),
                UiSizeBox.gapVertical(18.w),
                InkWell(
                  onTap: () {
                    setState(() {
                      isDontShowAgainChecked = !isDontShowAgainChecked;
                    });
                  },
                  child: Row(
                    children: [
                      (isDontShowAgainChecked
                              ? Assets.images_icons_ic_checkbox_check
                              : Assets.images_icons_ic_checkbox_uncheck)
                          .svg(
                        width: 15.w,
                        height: 15.w,
                        colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                      ),
                      UiSizeBox.gapHorizontal(6.w),
                      context.text.trade_open_order_confirm_dont_show_again.toText2(context.ts.label.sp14.w500.style),
                    ],
                  ),
                ),
                Spacer(),
                SizedBox(
                  height: 42.w,
                  child: Row(
                    children: [
                      Expanded(
                        child: DebouncedElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.resolveWith<Color>(
                              (states) {
                                return context.themeColors.btnBgCancel;
                              },
                            ),
                            foregroundColor: WidgetStateProperty.resolveWith<Color>(
                              (states) {
                                return context.themeColors.btnTextCancel;
                              },
                            ),
                            shape: WidgetStateProperty.all(
                              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                            ),
                          ),
                          onPressed: state.isExecuting
                              ? null
                              : () {
                                  Navigator.of(context).pop();
                                },
                          child: context.text.trade_cancel.toText2(context.ts.sp14.w600.style),
                        ),
                      ),
                      UiSizeBox.gapHorizontal(10.w),
                      Expanded(
                        child: DebouncedElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.resolveWith<Color>(
                              (states) {
                                if (states.contains(WidgetState.disabled)) {
                                  return context.themeColors.btnBgCancel;
                                }
                                return context.themeColors.main;
                              },
                            ),
                            foregroundColor: WidgetStateProperty.resolveWith<Color>(
                              (states) {
                                if (states.contains(WidgetState.disabled)) {
                                  return context.themeColors.btnTextCancel;
                                }
                                return context.themeColors.btnTextOpenLong;
                              },
                            ),
                            shape: WidgetStateProperty.all(
                              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                            ),
                          ),
                          onPressed: state.isExecuting
                              ? null
                              : () async {
                                  if (isDontShowAgainChecked) {
                                    context.read<TradeBloc>().add(TradeEvent.disableShowOrderConfirm());
                                  }
                                  context.read<TradeBloc>().add(TradeEvent.submitOpenOrder(widget.orderWay));
                                },
                          child: context.text.trade_confirm.toText2(context.ts.sp14.w600.style),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
