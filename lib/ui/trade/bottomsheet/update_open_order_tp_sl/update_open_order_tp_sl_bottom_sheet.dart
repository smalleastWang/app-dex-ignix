import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/core/utils/tpsl_type_utils.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_bottom_sheet.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/common/widgets/number_text_field/number_input_formatters.dart';
import 'package:iginx/ui/common/widgets/number_text_field/number_text_field_widget.dart';
import 'package:iginx/ui/common/widgets/price_text.dart';
import 'package:iginx/ui/trade/widget/popup_price_pnl_selector.dart';
import 'package:iginx/ui/trade_open_order/bloc/open_order_bloc.dart';
import 'package:iginx/ui/trade_open_order/bloc/open_order_event.dart';
import 'package:iginx/ui/trade_open_order/bloc/open_order_state.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UpdateOpenOrderTpSlBottomSheet extends StatefulWidget {
  static void show(BuildContext context, {required String? openOrderId}) {
    UiBottomSheet.showBottomSheet(
      context: context,
      title: context.text.trade_update_open_order_tp_sl,
      child: BlocProvider.value(
        value: context.read<OpenOrderBloc>(),
        child: UpdateOpenOrderTpSlBottomSheet(openOrderId: openOrderId!),
      ),
    );
  }

  final String openOrderId;
  const UpdateOpenOrderTpSlBottomSheet({super.key, required this.openOrderId});

  @override
  State<StatefulWidget> createState() => _UpdateOpenOrderTpSlBottomSheetState();
}

class _UpdateOpenOrderTpSlBottomSheetState extends State<UpdateOpenOrderTpSlBottomSheet> {
  final GlobalKey keyProfit = GlobalKey();
  final GlobalKey keyLoss = GlobalKey();

  final TextEditingController takeProfitTextController = TextEditingController();
  final TextEditingController stopLossTextController = TextEditingController();

  final FocusNode _takeProfitFocusNode = FocusNode();
  final FocusNode _stopLossFocusNode = FocusNode();

  @override
  void initState() {
    final state = context.read<OpenOrderBloc>().state;
    if (state.items.isNotEmpty) {
      final openOrderItemWrap = state.items.firstWhereOrNull((item) => item.openOrderItem.id == widget.openOrderId);
      if (openOrderItemWrap == null) return;

      if (NumberUtils.isZero(openOrderItemWrap.openOrderItem.tpPrice.ifNullOrEmpty("0"))) {
        takeProfitTextController.text = "";
      } else {
        final takeProfit = NumberUtils.formatFixed(openOrderItemWrap.openOrderItem.tpPrice.ifNullOrEmpty("0"));
        TextEditingValue takeProfitValue = TextEditingValue(
          text: takeProfit,
          selection: TextSelection.collapsed(offset: takeProfit.length),
        );

        final takeProfitFormatters = NumberInputFormatters.createFormatters(inputType: NumberInputType.positive);
        for (final formatter in takeProfitFormatters) {
          takeProfitValue = formatter.formatEditUpdate(takeProfitTextController.value, takeProfitValue);
        }
        takeProfitTextController.text = takeProfitValue.text;
      }

      if (NumberUtils.isZero(openOrderItemWrap.openOrderItem.slPrice.ifNullOrEmpty("0"))) {
        stopLossTextController.text = "";
      } else {
        final stopLoss = NumberUtils.formatFixed(openOrderItemWrap.openOrderItem.slPrice.ifNullOrEmpty("0"));
        TextEditingValue stopLossValue = TextEditingValue(
          text: stopLoss,
          selection: TextSelection.collapsed(offset: stopLoss.length),
        );

        final stopLossFormatters = NumberInputFormatters.createFormatters(
          inputType: TpSlTypeUtils.isPrice(openOrderItemWrap.userEnterOpenOrderParams.tpslType)
              ? NumberInputType.positive
              : NumberInputType.negative,
        );
        for (final formatter in stopLossFormatters) {
          stopLossValue = formatter.formatEditUpdate(stopLossTextController.value, stopLossValue);
        }
        stopLossTextController.text = stopLossValue.text;
      }
    }
    super.initState();
  }

  @override
  void dispose() {
    takeProfitTextController.dispose();
    stopLossTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // 在页面即将关闭时调用 resetTpsl 事件复原数据
        context.read<OpenOrderBloc>().add(OpenOrderEvent.resetTpsl(widget.openOrderId));
        return true;
      },
      child: BlocListener<OpenOrderBloc, OpenOrderState>(
        listener: (context, state) {
          if (state.items.isNotEmpty) {
            final openOrderItemWrap =
                state.items.firstWhereOrNull((item) => item.openOrderItem.id == widget.openOrderId);
            if (openOrderItemWrap == null) return;

            if (openOrderItemWrap.updateTpSlSuccess == true) {
              Navigator.of(context).pop();
            }
          }
        },
        child: BlocBuilder<OpenOrderBloc, OpenOrderState>(
          builder: (context, state) {
            final openOrderItemWrap =
                state.items.firstWhereOrNull((item) => item.openOrderItem.id == widget.openOrderId);
            if (openOrderItemWrap == null) return SizedBox.shrink();

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: context.themeColors.bgTextField,
                            borderRadius: BorderRadius.all(Radius.circular(8.w)),
                          ),
                          height: 36.w,
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          alignment: Alignment.center,
                          child: BlocListener<OpenOrderBloc, OpenOrderState>(
                            listener: (context, state) {
                              final openOrderItemWrap = state.items
                                  .firstWhereOrNull((element) => element.openOrderItem.id == widget.openOrderId);
                              if (openOrderItemWrap == null) return;

                              if (TpSlTypeUtils.isPrice(openOrderItemWrap.userEnterOpenOrderParams.tpslType)) {
                                final tpPrice = openOrderItemWrap.calculatedOpenOrderParams.tpPrice.ifNullOrEmpty("");
                                if (tpPrice.isNullOrEmpty()) {
                                  takeProfitTextController.text = "";
                                } else {
                                  takeProfitTextController.text = NumberUtils.formatThousandSeparator(tpPrice);
                                }
                              } else {
                                final tpPnl = openOrderItemWrap.calculatedOpenOrderParams.tpPnl.ifNullOrEmpty("");
                                if (tpPnl.isNullOrEmpty()) {
                                  takeProfitTextController.text = "";
                                } else {
                                  takeProfitTextController.text = NumberUtils.formatThousandSeparator(tpPnl);
                                }
                              }
                            },
                            listenWhen: (previous, current) {
                              if (previous.items.isNotEmpty && current.items.isNotEmpty) {
                                final previousOpenOrderItemWrap = previous.items
                                    .firstWhereOrNull((element) => element.openOrderItem.id == widget.openOrderId);
                                final currentOpenOrderItemWrap = current.items
                                    .firstWhereOrNull((element) => element.openOrderItem.id == widget.openOrderId);

                                return (previousOpenOrderItemWrap?.userEnterOpenOrderParams.tpslType !=
                                        currentOpenOrderItemWrap?.userEnterOpenOrderParams.tpslType ||
                                    currentOpenOrderItemWrap?.calculatedOpenOrderParams.isAllClear() == true);
                              }
                              return false;
                            },
                            child: NumberTextFieldWidget(
                              focusNode: _takeProfitFocusNode,
                              hintText: context.text.trade_update_open_order_tp_sl_take_profit,
                              controller: takeProfitTextController,
                              onChanged: (newValue) {
                                context
                                    .read<OpenOrderBloc>()
                                    .add(OpenOrderEvent.updateTakeProfit(widget.openOrderId, newValue));
                              },
                              textAlign: TextAlign.end,
                              prefix: context.text.trade_update_open_order_tp_sl_take_profit
                                  .toText2(context.ts.labelValue.sp12.w500.style),
                              suffix: InkWell(
                                key: keyProfit,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    (TpSlTypeUtils.isPrice(openOrderItemWrap.userEnterOpenOrderParams.tpslType)
                                            ? "${context.text.trade_update_open_order_tp_sl_price} (USDT)"
                                            : "${context.text.trade_update_open_order_tp_sl_pnl} (USDT)")
                                        .toText(context.themeColors.labelValue, 12.sp, fontWeight: FontWeight.w500),
                                    Assets.images_icons_ic_dropdown_arrow_down.svg(
                                      width: 16.w,
                                      height: 16.w,
                                      colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                                    ),
                                  ],
                                ),
                                onTap: () async {
                                  final newTpSlType = await PopupPricePnlSelector.show(
                                      context, keyProfit, openOrderItemWrap.userEnterOpenOrderParams.tpslType);
                                  if (newTpSlType != null && context.mounted) {
                                    context
                                        .read<OpenOrderBloc>()
                                        .add(OpenOrderEvent.updateTpSlType(widget.openOrderId, newTpSlType));
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                        UiSizeBox.gapVertical(8.w),
                        Builder(
                          builder: (context) {
                            final isPriceType =
                                TpSlTypeUtils.isPrice(openOrderItemWrap.userEnterOpenOrderParams.tpslType);

                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                (isPriceType
                                        ? context.text.trade_update_open_order_tp_sl_est_profit
                                        : context.text.trade_update_open_order_tp_sl_trigger_price)
                                    .toText2(
                                  context.ts.label.sp12.w500.style,
                                ),
                                PriceText(
                                  openOrderItemWrap.openOrderItem.pairId,
                                  isPriceType
                                      ? openOrderItemWrap.calculatedOpenOrderParams.tpPnl
                                      : openOrderItemWrap.calculatedOpenOrderParams.tpPrice,
                                  priceMode: PriceMode.price,
                                  color: context.themeColors.main,
                                  fontWeight: FontWeight.w500,
                                  needDollarSymbol: true,
                                  fontSize: 12.sp,
                                )
                              ],
                            );
                          },
                        ),
                        UiSizeBox.gapVertical(12.w),
                        Container(
                          decoration: BoxDecoration(
                            color: context.themeColors.bgTextField,
                            borderRadius: BorderRadius.all(Radius.circular(8.w)),
                          ),
                          height: 36.w,
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          alignment: Alignment.center,
                          child: BlocListener<OpenOrderBloc, OpenOrderState>(
                            listener: (context, state) {
                              final openOrderItemWrap = state.items
                                  .firstWhereOrNull((element) => element.openOrderItem.id == widget.openOrderId);
                              if (openOrderItemWrap == null) return;

                              if (TpSlTypeUtils.isPrice(openOrderItemWrap.userEnterOpenOrderParams.tpslType)) {
                                final slPrice = openOrderItemWrap.calculatedOpenOrderParams.slPrice.ifNullOrEmpty("");
                                if (slPrice.isNullOrEmpty()) {
                                  stopLossTextController.text = "";
                                } else {
                                  stopLossTextController.text = NumberUtils.formatThousandSeparator(slPrice);
                                }
                              } else {
                                final slPnl = openOrderItemWrap.calculatedOpenOrderParams.slPnl.ifNullOrEmpty("");
                                if (slPnl.isNullOrEmpty()) {
                                  stopLossTextController.text = "";
                                } else {
                                  stopLossTextController.text = NumberUtils.formatThousandSeparator(slPnl);
                                }
                              }
                            },
                            listenWhen: (previous, current) {
                              if (previous.items.isNotEmpty && current.items.isNotEmpty) {
                                final previousOpenOrderItemWrap = previous.items
                                    .firstWhereOrNull((element) => element.openOrderItem.id == widget.openOrderId);
                                final currentOpenOrderItemWrap = current.items
                                    .firstWhereOrNull((element) => element.openOrderItem.id == widget.openOrderId);

                                return (previousOpenOrderItemWrap?.userEnterOpenOrderParams.tpslType !=
                                        currentOpenOrderItemWrap?.userEnterOpenOrderParams.tpslType ||
                                    currentOpenOrderItemWrap?.calculatedOpenOrderParams.isAllClear() == true);
                              }
                              return false;
                            },
                            child: NumberTextFieldWidget(
                              focusNode: _stopLossFocusNode,
                              hintText: context.text.trade_update_open_order_tp_sl_stop_loss,
                              inputType: TpSlTypeUtils.isPrice(openOrderItemWrap.userEnterOpenOrderParams.tpslType)
                                  ? NumberInputType.positive
                                  : NumberInputType.negative,
                              controller: stopLossTextController,
                              textAlign: TextAlign.end,
                              prefix: context.text.trade_update_open_order_tp_sl_stop_loss
                                  .toText2(context.ts.labelValue.sp12.w500.style),
                              onChanged: (newValue) {
                                context
                                    .read<OpenOrderBloc>()
                                    .add(OpenOrderEvent.updateStopLoss(widget.openOrderId, newValue));
                              },
                              suffix: InkWell(
                                key: keyLoss,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    (TpSlTypeUtils.isPrice(openOrderItemWrap.userEnterOpenOrderParams.tpslType)
                                            ? "${context.text.trade_update_open_order_tp_sl_price} (USDT)"
                                            : "${context.text.trade_update_open_order_tp_sl_pnl} (USDT)")
                                        .toText(context.themeColors.labelValue, 12.sp, fontWeight: FontWeight.w500),
                                    Assets.images_icons_ic_dropdown_arrow_down.svg(
                                      width: 16.w,
                                      height: 16.w,
                                      colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                                    ),
                                  ],
                                ),
                                onTap: () async {
                                  final newTpSlType = await PopupPricePnlSelector.show(
                                      context, keyLoss, openOrderItemWrap.userEnterOpenOrderParams.tpslType);
                                  if (newTpSlType != null && context.mounted) {
                                    context
                                        .read<OpenOrderBloc>()
                                        .add(OpenOrderEvent.updateTpSlType(widget.openOrderId, newTpSlType));
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                        UiSizeBox.gapVertical(8.w),
                        BlocBuilder<OpenOrderBloc, OpenOrderState>(
                          builder: (context, state) {
                            final openOrderItemWrap =
                                state.items.firstWhereOrNull((item) => item.openOrderItem.id == widget.openOrderId);
                            if (openOrderItemWrap == null) return SizedBox.shrink();

                            final isPriceType =
                                TpSlTypeUtils.isPrice(openOrderItemWrap.userEnterOpenOrderParams.tpslType);

                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                (isPriceType
                                        ? context.text.trade_update_open_order_tp_sl_est_loss
                                        : context.text.trade_update_open_order_tp_sl_trigger_price)
                                    .toText2(
                                  context.ts.label.sp12.w500.style,
                                ),
                                PriceText(
                                  openOrderItemWrap.openOrderItem.pairId,
                                  isPriceType
                                      ? openOrderItemWrap.calculatedOpenOrderParams.slPnl
                                      : openOrderItemWrap.calculatedOpenOrderParams.slPrice,
                                  priceMode: PriceMode.price,
                                  color: context.themeColors.red,
                                  fontWeight: FontWeight.w500,
                                  needDollarSymbol: true,
                                  fontSize: 12.sp,
                                )
                              ],
                            );
                          },
                        ),
                        UiSizeBox.gapVertical(12.w),
                        SizedBox(
                          height: 36.w,
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: context.themeColors.btnBgTpslClear,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                            ),
                            onPressed: () {
                              context.read<OpenOrderBloc>().add(OpenOrderEvent.clear(widget.openOrderId));
                            },
                            child: context.text.trade_update_open_order_tp_sl_clear_all
                                .toText2(context.ts.btnTextTpslClear.sp14.w500.style),
                          ),
                        ),
                        UiSizeBox.gapVertical(12.w),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(12.w)),
                            border: Border.all(
                              color: context.themeColors.bgTipsBorder,
                              width: 1.w,
                            ),
                            color: context.themeColors.bgTips,
                          ),
                          padding: EdgeInsets.all(12.w),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Assets.images_icons_ic_warring.svg(
                                width: 16.w,
                                height: 16.w,
                                colorFilter: ColorFilter.mode(context.themeColors.tipsIcon, BlendMode.srcIn),
                              ),
                              UiSizeBox.gapHorizontal(4.w),
                              Expanded(
                                child: context.text.trade_update_open_order_tp_sl_remove_tp_sl_order.toText2(
                                  context.ts.tipsText.sp10.w500.style,
                                ),
                              )
                            ],
                          ),
                        ),
                        UiSizeBox.gapVertical(12.w),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            context.text.trade_update_open_order_tp_sl_index_price
                                .toText2(context.ts.label.sp12.w500.style),
                            Spacer(),
                            PriceText(
                              openOrderItemWrap.openOrderItem.pairId,
                              openOrderItemWrap.indexPrice,
                              color: context.themeColors.labelValue,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              priceMode: PriceMode.price,
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                UiSizeBox.gapVertical(16.w),
                SizedBox(
                  height: 36.w,
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.themeColors.btnBgConfirm,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                    ),
                    onPressed: () {
                      context.read<OpenOrderBloc>().add(OpenOrderEvent.submitTpSl(widget.openOrderId));
                    },
                    child: context.text.trade_update_open_order_tp_sl_confirm
                        .toText2(context.ts.btnConfirmText.sp14.w600.style),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
