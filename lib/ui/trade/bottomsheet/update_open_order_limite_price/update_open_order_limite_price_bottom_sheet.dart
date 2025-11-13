import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/core/utils/order_way_utils.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_bottom_sheet.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/common/widgets/number_text_field/number_text_field_widget.dart';
import 'package:iginx/ui/trade_open_order/bloc/open_order_bloc.dart';
import 'package:iginx/ui/trade_open_order/bloc/open_order_event.dart';
import 'package:iginx/ui/trade_open_order/bloc/open_order_state.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toastification/toastification.dart';

class UpdateOpenOrderLimitPriceBottomSheet extends StatefulWidget {
  static void show(BuildContext context, {required String? openOrderId}) {
    UiBottomSheet.showBottomSheet(
        context: context,
        title: context.text.trade_update_open_order_adjust_price,
        child: BlocProvider.value(
          value: context.read<OpenOrderBloc>(),
          child: UpdateOpenOrderLimitPriceBottomSheet(openOrderId: openOrderId!),
        ),
        maxHeightFactor: 0.3);
  }

  final String openOrderId;
  const UpdateOpenOrderLimitPriceBottomSheet({super.key, required this.openOrderId});

  @override
  State<StatefulWidget> createState() => _UpdateOpenOrderLimitPriceBottomSheetState();
}

class _UpdateOpenOrderLimitPriceBottomSheetState extends State<UpdateOpenOrderLimitPriceBottomSheet> {
  final TextEditingController priceTextController = TextEditingController();
  final FocusNode _priceFocusNode = FocusNode();
  @override
  void initState() {
    final state = context.read<OpenOrderBloc>().state;
    if (state.items.isNotEmpty) {
      final openOrderItemWrap = state.items.firstWhereOrNull((item) => item.openOrderItem.id == widget.openOrderId);
      if (openOrderItemWrap == null) return;

      priceTextController.text = openOrderItemWrap.openOrderItem.price.ifNullOrEmpty("0");
    }
    super.initState();
  }

  @override
  void dispose() {
    priceTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OpenOrderBloc, OpenOrderState>(
      listener: (context, state) {
        if (state.items.isNotEmpty) {
          final openOrderItemWrap = state.items.firstWhereOrNull((item) => item.openOrderItem.id == widget.openOrderId);
          if (openOrderItemWrap == null) return;

          if (openOrderItemWrap.updateAdjustPriceSuccess == true) {
            Navigator.of(context).pop();
          }
        }
      },
      child: BlocBuilder<OpenOrderBloc, OpenOrderState>(
        builder: (context, state) {
          final openOrderItemWrap = state.items.firstWhereOrNull((item) => item.openOrderItem.id == widget.openOrderId);
          if (openOrderItemWrap == null) return SizedBox.shrink();

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      context.text.trade_update_open_order_adjust_price_tips
                          .toText2(context.ts.labelValue.sp14.w500.style),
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
                            if (state.items.isNotEmpty) {
                              final openOrderItemWrap =
                                  state.items.firstWhereOrNull((item) => item.openOrderItem.id == widget.openOrderId);
                              if (openOrderItemWrap == null) return;

                              priceTextController.text = openOrderItemWrap.userEnterOpenOrderParams.price;
                            }
                          },
                          listenWhen: (previous, current) {
                            if (previous.items.isNotEmpty && current.items.isNotEmpty) {
                              final previousOpenOrderItemWrap = previous.items
                                  .firstWhereOrNull((item) => item.openOrderItem.id == widget.openOrderId);
                              final currentOpenOrderItemWrap =
                                  current.items.firstWhereOrNull((item) => item.openOrderItem.id == widget.openOrderId);
                              return previousOpenOrderItemWrap?.userEnterOpenOrderParams.price !=
                                  currentOpenOrderItemWrap?.userEnterOpenOrderParams.price;
                            }
                            return false;
                          },
                          child: NumberTextFieldWidget(
                            focusNode: _priceFocusNode,
                            hintText: context.text.trade_update_open_order_tp_sl_price,
                            controller: priceTextController,
                            onChanged: (newValue) {
                              context
                                  .read<OpenOrderBloc>()
                                  .add(OpenOrderEvent.updatePrice(widget.openOrderId, newValue));
                            },
                            suffix: context.text.trade_usdt
                                .toText(context.themeColors.label, 12.sp, fontWeight: FontWeight.w400),
                          ),
                        ),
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
                    backgroundColor: context.themeColors.main,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                  ),
                  onPressed: NumberUtils.isZero(openOrderItemWrap.userEnterOpenOrderParams.price)
                      ? null
                      : () {
                          if (openOrderItemWrap.calculatedOpenOrderParams.isAllClear()) {
                            context.read<OpenOrderBloc>().add(OpenOrderEvent.submitTpSl(widget.openOrderId));
                          } else {
                            final isLongOpenOrder =
                                OrderWayUtils.isLongByType(openOrderItemWrap.openOrderItem.orderWay);

                            if (openOrderItemWrap.calculatedOpenOrderParams.tpPrice.isNotEmpty() &&
                                !NumberUtils.isZero(openOrderItemWrap.calculatedOpenOrderParams.tpPrice)) {
                              final tpPriceCompareResult = NumberUtils.compareStringNumbers(
                                  openOrderItemWrap.calculatedOpenOrderParams.tpPrice!,
                                  openOrderItemWrap.openOrderItem.price!);
                              if (tpPriceCompareResult !=
                                  (isLongOpenOrder ? CompareResult.greater : CompareResult.less)) {
                                toastification.show(
                                  context: context,
                                  type: ToastificationType.error,
                                  style: ToastificationStyle.flatColored,
                                  title: Text(
                                      "${context.text.trade_update_open_order_tp_sl_take_profit_price_for_this_trade_should_be} ${isLongOpenOrder ? context.text.trade_update_open_order_tp_sl_higher : context.text.trade_update_open_order_tp_sl_lower} ${NumberUtils.formatFixed(openOrderItemWrap.openOrderItem.price!)}"),
                                  alignment: Alignment.topCenter,
                                  autoCloseDuration: const Duration(seconds: 4),
                                  borderRadius: BorderRadius.circular(12.0),
                                );
                                return;
                              }
                            }

                            if (openOrderItemWrap.calculatedOpenOrderParams.slPrice.isNotEmpty() &&
                                !NumberUtils.isZero(openOrderItemWrap.calculatedOpenOrderParams.slPrice)) {
                              final slPriceCompareResult = NumberUtils.compareStringNumbers(
                                  openOrderItemWrap.calculatedOpenOrderParams.slPrice!,
                                  openOrderItemWrap.openOrderItem.price!);
                              if (slPriceCompareResult !=
                                  (!isLongOpenOrder ? CompareResult.greater : CompareResult.less)) {
                                toastification.show(
                                  context: context,
                                  type: ToastificationType.error,
                                  style: ToastificationStyle.flatColored,
                                  title: Text(
                                      "${context.text.trade_update_open_order_tp_sl_stop_loss_price_for_this_trade_should_be} ${!isLongOpenOrder ? context.text.trade_update_open_order_tp_sl_higher : context.text.trade_update_open_order_tp_sl_lower} ${NumberUtils.formatFixed(openOrderItemWrap.openOrderItem.price!)}"),
                                  alignment: Alignment.topCenter,
                                  autoCloseDuration: const Duration(seconds: 4),
                                  borderRadius: BorderRadius.circular(12.0),
                                );
                                return;
                              }
                            }

                            context.read<OpenOrderBloc>().add(OpenOrderEvent.submitAdjustPrice(widget.openOrderId));
                          }
                        },
                  child: context.text.trade_update_open_order_tp_sl_confirm
                      .toText2(context.ts.btnConfirmText.sp14.w600.style),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
