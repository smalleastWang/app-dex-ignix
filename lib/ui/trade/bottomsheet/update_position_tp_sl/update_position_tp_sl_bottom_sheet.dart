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
import 'package:iginx/ui/trade_active_position/bloc/active_position_bloc.dart';
import 'package:iginx/ui/trade_active_position/bloc/active_position_event.dart';
import 'package:iginx/ui/trade_active_position/bloc/active_position_state.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UpdatePositionTpSlBottomSheet extends StatefulWidget {
  static show(BuildContext context, {required String? positionId}) {
    if (positionId.isNullOrEmpty()) return;

    UiBottomSheet.showBottomSheet(
      context: context,
      title: context.text.trade_update_position_tp_sl,
      child: BlocProvider.value(
        value: context.read<ActivePositionBloc>(),
        child: UpdatePositionTpSlBottomSheet(positionId: positionId!),
      ),
      maxHeightFactor: 0.75,
    );
  }

  final String positionId;
  const UpdatePositionTpSlBottomSheet({super.key, required this.positionId});

  @override
  State<StatefulWidget> createState() => _UpdatePositionTpSlBottomSheetState();
}

class _UpdatePositionTpSlBottomSheetState extends State<UpdatePositionTpSlBottomSheet> {
  final GlobalKey keyProfit = GlobalKey();
  final GlobalKey keyLoss = GlobalKey();

  final TextEditingController takeProfitTextController = TextEditingController();
  final TextEditingController stopLossTextController = TextEditingController();
  final TextEditingController positionSizeTextController = TextEditingController();

  final FocusNode _takeProfitFocusNode = FocusNode();
  final FocusNode _stopLossFocusNode = FocusNode();
  final FocusNode _positionSizeFocusNode = FocusNode();

  @override
  void initState() {
    final state = context.read<ActivePositionBloc>().state;

    if (state.positions.isNotEmpty) {
      final positionItemWrap = state.positions.firstWhereOrNull((element) => element.position.id == widget.positionId);
      if (positionItemWrap == null) return;

      if (NumberUtils.isZero(positionItemWrap.calculatedPositionParams.tpPrice.ifNullOrEmpty("0"))) {
        takeProfitTextController.text = "";
      } else {
        final takeProfit =
            NumberUtils.formatFixed(positionItemWrap.calculatedPositionParams.tpPrice.ifNullOrEmpty("0"));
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

      if (NumberUtils.isZero(positionItemWrap.calculatedPositionParams.slPrice.ifNullOrEmpty("0"))) {
        stopLossTextController.text = "";
      } else {
        final stopLoss = NumberUtils.formatFixed(positionItemWrap.calculatedPositionParams.slPrice.ifNullOrEmpty("0"));
        TextEditingValue stopLossValue = TextEditingValue(
          text: stopLoss,
          selection: TextSelection.collapsed(offset: stopLoss.length),
        );

        final stopLossFormatters = NumberInputFormatters.createFormatters(
          inputType: TpSlTypeUtils.isPrice(positionItemWrap.userEnterPositionParams.tpslType)
              ? NumberInputType.positive
              : NumberInputType.negative,
        );
        for (final formatter in stopLossFormatters) {
          stopLossValue = formatter.formatEditUpdate(stopLossTextController.value, stopLossValue);
        }
        stopLossTextController.text = stopLossValue.text;
      }

      final targetPositionSize = positionItemWrap.userEnterPositionParams.targetPositionSize.ifNullOrEmpty("0");
      if (NumberUtils.isZero(targetPositionSize)) {
        positionSizeTextController.text = "";
      } else {
        positionSizeTextController.text = NumberUtils.formatThousandSeparator(targetPositionSize);
      }
    }
    super.initState();
  }

  @override
  void dispose() {
    takeProfitTextController.dispose();
    stopLossTextController.dispose();
    positionSizeTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // 在页面即将关闭时调用 resetTpsl 事件复原数据
        context.read<ActivePositionBloc>().add(ActivePositionEvent.resetTpsl(widget.positionId));
        return true;
      },
      child: BlocListener<ActivePositionBloc, ActivePositionState>(
        listener: (context, state) {
          if (state.message?.type == ActivePositionMessageType.successSubmitTpSl) {
            Navigator.of(context).pop();
          }
        },
        child: BlocBuilder<ActivePositionBloc, ActivePositionState>(
          builder: (context, state) {
            final positionItemWrap =
                state.positions.firstWhereOrNull((element) => element.position.id == widget.positionId);
            if (positionItemWrap == null) return SizedBox.shrink();
            final positionItem = positionItemWrap.position;

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: context.themeColors.bgTextField,
                            borderRadius: BorderRadius.all(Radius.circular(4.w)),
                          ),
                          height: 36.w,
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          alignment: Alignment.center,
                          child: BlocListener<ActivePositionBloc, ActivePositionState>(
                            listener: (context, state) {
                              final positionItemWrap = state.positions
                                  .firstWhereOrNull((element) => element.position.id == widget.positionId);
                              if (positionItemWrap == null) return;

                              if (TpSlTypeUtils.isPrice(positionItemWrap.userEnterPositionParams.tpslType)) {
                                final tpPrice = positionItemWrap.calculatedPositionParams.tpPrice.ifNullOrEmpty("");
                                if (tpPrice.isNullOrEmpty()) {
                                  takeProfitTextController.text = "";
                                } else {
                                  takeProfitTextController.text = NumberUtils.formatThousandSeparator(tpPrice);
                                }
                              } else {
                                final tpPnl = positionItemWrap.calculatedPositionParams.tpPnl.ifNullOrEmpty("");
                                if (tpPnl.isNullOrEmpty()) {
                                  takeProfitTextController.text = "";
                                } else {
                                  takeProfitTextController.text = NumberUtils.formatThousandSeparator(tpPnl);
                                }
                              }
                            },
                            listenWhen: (previous, current) {
                              if (previous.positions.isNotEmpty && current.positions.isNotEmpty) {
                                final previousPosition = previous.positions
                                    .firstWhereOrNull((element) => element.position.id == widget.positionId);
                                final currentPosition = current.positions
                                    .firstWhereOrNull((element) => element.position.id == widget.positionId);

                                return (previousPosition?.userEnterPositionParams.tpslType !=
                                        currentPosition?.userEnterPositionParams.tpslType ||
                                    currentPosition?.calculatedPositionParams.isAllClear() == true);
                              }
                              return false;
                            },
                            child: NumberTextFieldWidget(
                              focusNode: _takeProfitFocusNode,
                              hintText: context.text.trade_update_position_tp_sl_take_profit,
                              controller: takeProfitTextController,
                              textAlign: TextAlign.end,
                              onChanged: (newValue) {
                                context
                                    .read<ActivePositionBloc>()
                                    .add(ActivePositionEvent.updateTakeProfit(widget.positionId, newValue));
                              },
                              prefix: context.text.trade_update_position_tp_sl_take_profit
                                  .toText2(context.ts.labelValue.sp12.w500.style),
                              suffix: InkWell(
                                key: keyProfit,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    (TpSlTypeUtils.isPrice(positionItemWrap.userEnterPositionParams.tpslType)
                                            ? "${context.text.trade_update_position_tp_sl_price} (USDT)"
                                            : "${context.text.trade_update_position_tp_sl_pnl} (USDT)")
                                        .toText2(context.ts.label.sp12.w500.style),
                                    Assets.images_icons_ic_dropdown_arrow_down.svg(
                                      width: 16.w,
                                      height: 16.w,
                                      colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                                    ),
                                  ],
                                ),
                                onTap: () async {
                                  final newTpSlType = await PopupPricePnlSelector.show(
                                      context, keyProfit, positionItemWrap.userEnterPositionParams.tpslType);
                                  if (newTpSlType != null && context.mounted) {
                                    context
                                        .read<ActivePositionBloc>()
                                        .add(ActivePositionEvent.updateTpSlType(widget.positionId, newTpSlType));
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                        UiSizeBox.gapVertical(8.w),
                        Builder(builder: (context) {
                          final isPriceType = TpSlTypeUtils.isPrice(positionItemWrap.userEnterPositionParams.tpslType);

                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              (isPriceType
                                      ? context.text.trade_update_position_tp_sl_est_profit
                                      : context.text.trade_update_position_tp_sl_trigger_price)
                                  .toText2(context.ts.label.sp12.w500.style),
                              PriceText(
                                positionItemWrap.position.pairId,
                                isPriceType
                                    ? positionItemWrap.calculatedPositionParams.tpPnl
                                    : positionItemWrap.calculatedPositionParams.tpPrice,
                                priceMode: PriceMode.price,
                                color: context.themeColors.main,
                                fontWeight: FontWeight.w500,
                                needDollarSymbol: true,
                                fontSize: 12.sp,
                              )
                            ],
                          );
                        }),
                        UiSizeBox.gapVertical(12.w),
                        Container(
                          decoration: BoxDecoration(
                            color: context.themeColors.bgTextField,
                            borderRadius: BorderRadius.all(Radius.circular(4.w)),
                          ),
                          height: 36.w,
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          alignment: Alignment.center,
                          child: BlocListener<ActivePositionBloc, ActivePositionState>(
                            listener: (context, state) {
                              final positionItemWrap = state.positions
                                  .firstWhereOrNull((element) => element.position.id == widget.positionId);
                              if (positionItemWrap == null) return;

                              if (TpSlTypeUtils.isPrice(positionItemWrap.userEnterPositionParams.tpslType)) {
                                final slPrice = positionItemWrap.calculatedPositionParams.slPrice.ifNullOrEmpty("");
                                if (slPrice.isNullOrEmpty()) {
                                  stopLossTextController.text = "";
                                } else {
                                  stopLossTextController.text = NumberUtils.formatThousandSeparator(slPrice);
                                }
                              } else {
                                final slPnl = positionItemWrap.calculatedPositionParams.slPnl.ifNullOrEmpty("");
                                if (slPnl.isNullOrEmpty()) {
                                  stopLossTextController.text = "";
                                } else {
                                  stopLossTextController.text = NumberUtils.formatThousandSeparator(slPnl);
                                }
                              }
                            },
                            listenWhen: (previous, current) {
                              if (previous.positions.isNotEmpty && current.positions.isNotEmpty) {
                                final previousPosition = previous.positions
                                    .firstWhereOrNull((element) => element.position.id == widget.positionId);
                                final currentPosition = current.positions
                                    .firstWhereOrNull((element) => element.position.id == widget.positionId);

                                return (previousPosition?.userEnterPositionParams.tpslType !=
                                        currentPosition?.userEnterPositionParams.tpslType ||
                                    currentPosition?.calculatedPositionParams.isAllClear() == true);
                              }
                              return false;
                            },
                            child: NumberTextFieldWidget(
                              focusNode: _stopLossFocusNode,
                              hintText: context.text.trade_update_position_tp_sl_stop_loss,
                              inputType: TpSlTypeUtils.isPrice(positionItemWrap.userEnterPositionParams.tpslType)
                                  ? NumberInputType.positive
                                  : NumberInputType.negative,
                              controller: stopLossTextController,
                              textAlign: TextAlign.end,
                              onChanged: (newValue) {
                                context
                                    .read<ActivePositionBloc>()
                                    .add(ActivePositionEvent.updateStopLoss(widget.positionId, newValue));
                              },
                              prefix: context.text.trade_update_position_tp_sl_stop_loss
                                  .toText2(context.ts.labelValue.sp12.w500.style),
                              suffix: InkWell(
                                key: keyLoss,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    (TpSlTypeUtils.isPrice(positionItemWrap.userEnterPositionParams.tpslType)
                                            ? "${context.text.trade_update_position_tp_sl_price} (USDT)"
                                            : "${context.text.trade_update_position_tp_sl_pnl} (USDT)")
                                        .toText2(context.ts.label.sp12.w500.style),
                                    Assets.images_icons_ic_dropdown_arrow_down.svg(
                                      width: 16.w,
                                      height: 16.w,
                                      colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
                                    ),
                                  ],
                                ),
                                onTap: () async {
                                  final newTpSlType = await PopupPricePnlSelector.show(
                                      context, keyLoss, positionItemWrap.userEnterPositionParams.tpslType);
                                  if (newTpSlType != null && context.mounted) {
                                    context
                                        .read<ActivePositionBloc>()
                                        .add(ActivePositionEvent.updateTpSlType(widget.positionId, newTpSlType));
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                        UiSizeBox.gapVertical(8.w),
                        BlocBuilder<ActivePositionBloc, ActivePositionState>(
                          builder: (context, state) {
                            final positionItemWrap =
                                state.positions.firstWhereOrNull((element) => element.position.id == widget.positionId);
                            if (positionItemWrap == null) return SizedBox.shrink();

                            final isPriceType =
                                TpSlTypeUtils.isPrice(positionItemWrap.userEnterPositionParams.tpslType);

                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                (isPriceType
                                        ? context.text.trade_update_position_tp_sl_est_loss
                                        : context.text.trade_update_position_tp_sl_trigger_price)
                                    .toText2(context.ts.label.sp12.w500.style),
                                PriceText(
                                  positionItemWrap.position.pairId,
                                  isPriceType
                                      ? positionItemWrap.calculatedPositionParams.slPnl
                                      : positionItemWrap.calculatedPositionParams.slPrice,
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
                        // UiSizeBox.gapVertical(12.w),
                        // Container(
                        //   decoration: BoxDecoration(
                        //     color: context.themeColors.bgTextField,
                        //     borderRadius: BorderRadius.all(Radius.circular(4.w)),
                        //   ),
                        //   height: 36.w,
                        //   padding: EdgeInsets.symmetric(horizontal: 12.w),
                        //   alignment: Alignment.center,
                        //   child: BlocListener<ActivePositionBloc, ActivePositionState>(
                        //     listener: (context, state) {
                        //       final positionItemWrap = state.positions
                        //           .firstWhereOrNull((element) => element.position.id == widget.positionId);
                        //       if (positionItemWrap == null) return;

                        //       final targetPositionSize =
                        //           positionItemWrap.userEnterPositionParams.targetPositionSize.ifNullOrEmpty("");
                        //       if (targetPositionSize.isNullOrEmpty()) {
                        //         positionSizeTextController.text = "";
                        //       } else {
                        //         positionSizeTextController.text =
                        //             NumberUtils.formatThousandSeparator(targetPositionSize);
                        //       }
                        //     },
                        //     listenWhen: (previous, current) {
                        //       if (previous.positions.isNotEmpty && current.positions.isNotEmpty) {
                        //         final previousPosition = previous.positions
                        //             .firstWhereOrNull((element) => element.position.id == widget.positionId);
                        //         final currentPosition = current.positions
                        //             .firstWhereOrNull((element) => element.position.id == widget.positionId);

                        //         return (previousPosition?.userEnterPositionParams.targetPositionSize !=
                        //             currentPosition?.userEnterPositionParams.targetPositionSize);
                        //       }
                        //       return false;
                        //     },
                        //     child: NumberTextFieldWidget(
                        //       focusNode: _positionSizeFocusNode,
                        //       hintText: context.text.trade_update_position_tpsl_position_size_position_size_amount,
                        //       controller: positionSizeTextController,
                        //       textAlign: TextAlign.end,
                        //       onChanged: (newValue) {
                        //         context
                        //             .read<ActivePositionBloc>()
                        //             .add(ActivePositionEvent.updateTargetPositionSize(widget.positionId, newValue));
                        //       },
                        //       prefix: context.text.trade_update_position_tpsl_position_size_position_size_amount
                        //           .toText2(context.ts.labelValue.sp12.w500.style),
                        //       suffix: "USD".toText2(context.ts.label.sp12.w500.style),
                        //     ),
                        //   ),
                        // ),
                        // UiSizeBox.gapVertical(8.w),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //   children: [
                        //     context.text.trade_update_position_tpsl_position_size_available
                        //         .toText2(context.ts.label.sp12.w500.style),
                        //     PriceText(
                        //       positionItemWrap.position.pairId,
                        //       positionItemWrap.position.holdSize,
                        //       priceMode: PriceMode.balance,
                        //       color: context.themeColors.labelValue,
                        //       fontWeight: FontWeight.w500,
                        //       needDollarSymbol: true,
                        //       fontSize: 12.sp,
                        //     )
                        //   ],
                        // ),
                        // UiSizeBox.gapVertical(8.w),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //   children: [
                        //     SizedBox(
                        //       width: 80.w,
                        //       height: 32.w,
                        //       child: ElevatedButton(
                        //         style: ElevatedButton.styleFrom(
                        //           backgroundColor: Colors.transparent,
                        //           foregroundColor: ColorName.white,
                        //           elevation: 0,
                        //           shape: RoundedRectangleBorder(
                        //             borderRadius: BorderRadius.circular(16.w),
                        //             side: BorderSide(color: ColorName.ff242424, width: 1.w),
                        //           ),
                        //           padding: EdgeInsets.zero,
                        //           textStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
                        //         ),
                        //         onPressed: () {
                        //           context.read<ActivePositionBloc>().add(
                        //               ActivePositionEvent.updateTargetPositionSizeByPercentage(
                        //                   widget.positionId, "0.25"));
                        //         },
                        //         child: Text("25%"),
                        //       ),
                        //     ),
                        //     SizedBox(
                        //       width: 80.w,
                        //       height: 32.w,
                        //       child: ElevatedButton(
                        //         style: ElevatedButton.styleFrom(
                        //           backgroundColor: Colors.transparent,
                        //           foregroundColor: ColorName.white,
                        //           elevation: 0,
                        //           shape: RoundedRectangleBorder(
                        //             borderRadius: BorderRadius.circular(16.w),
                        //             side: BorderSide(color: ColorName.ff242424, width: 1.w),
                        //           ),
                        //           padding: EdgeInsets.zero,
                        //           textStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
                        //         ),
                        //         onPressed: () {
                        //           context.read<ActivePositionBloc>().add(
                        //               ActivePositionEvent.updateTargetPositionSizeByPercentage(
                        //                   widget.positionId, "0.5"));
                        //         },
                        //         child: Text("50%"),
                        //       ),
                        //     ),
                        //     SizedBox(
                        //       width: 80.w,
                        //       height: 32.w,
                        //       child: ElevatedButton(
                        //         style: ElevatedButton.styleFrom(
                        //           backgroundColor: Colors.transparent,
                        //           foregroundColor: ColorName.white,
                        //           elevation: 0,
                        //           shape: RoundedRectangleBorder(
                        //             borderRadius: BorderRadius.circular(16.w),
                        //             side: BorderSide(color: ColorName.ff242424, width: 1.w),
                        //           ),
                        //           padding: EdgeInsets.zero,
                        //           textStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
                        //         ),
                        //         onPressed: () {
                        //           context.read<ActivePositionBloc>().add(
                        //               ActivePositionEvent.updateTargetPositionSizeByPercentage(
                        //                   widget.positionId, "0.75"));
                        //         },
                        //         child: Text("75%"),
                        //       ),
                        //     ),
                        //     SizedBox(
                        //       width: 80.w,
                        //       height: 32.w,
                        //       child: ElevatedButton(
                        //         style: ElevatedButton.styleFrom(
                        //           backgroundColor: Colors.transparent,
                        //           foregroundColor: ColorName.white,
                        //           elevation: 0,
                        //           shape: RoundedRectangleBorder(
                        //             borderRadius: BorderRadius.circular(16.w),
                        //             side: BorderSide(color: ColorName.ff242424, width: 1.w),
                        //           ),
                        //           padding: EdgeInsets.zero,
                        //           textStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
                        //         ),
                        //         onPressed: () {
                        //           context.read<ActivePositionBloc>().add(
                        //               ActivePositionEvent.updateTargetPositionSizeByPercentage(widget.positionId, "1"));
                        //         },
                        //         child: Text("100%"),
                        //       ),
                        //     ),
                        //   ],
                        // ),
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
                              context.read<ActivePositionBloc>().add(ActivePositionEvent.clearTpSl(widget.positionId));
                            },
                            child: context.text.trade_update_position_tp_sl_clear_all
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
                                child: context.text.trade_update_position_tp_sl_clear_all_description.toText2(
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
                            context.text.trade_update_position_tp_sl_index_price
                                .toText2(context.ts.label.sp12.w500.style),
                            Spacer(),
                            PriceText(
                              positionItem.pairId,
                              positionItemWrap.indexPrice,
                              color: context.themeColors.labelValue,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              priceMode: PriceMode.price,
                            )
                          ],
                        ),
                        UiSizeBox.gapVertical(12.w),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            context.text.trade_update_position_tp_sl_liq_price
                                .toText2(context.ts.label.sp12.w500.style),
                            Spacer(),
                            PriceText(
                              positionItem.pairId,
                              positionItem.liqPrice,
                              color: context.themeColors.yellow,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                              priceMode: PriceMode.price,
                            ),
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
                      context.read<ActivePositionBloc>().add(ActivePositionEvent.submitTpSl(widget.positionId));
                    },
                    child: context.text.trade_update_position_tp_sl_confirm
                        .toText2(context.ts.btnConfirmText.sp14.w600.style),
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
