import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/image_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/core/utils/order_type_utils.dart';
import 'package:iginx/core/utils/order_way_utils.dart';
import 'package:iginx/core/utils/position_type_utils.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_bottom_sheet.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/widgets/debounced_elevated_button.dart';
import 'package:iginx/ui/common/widgets/price_text.dart';
import 'package:iginx/ui/trade/bottomsheet/close_order_confirm/close_order_confirm_bloc.dart';
import 'package:iginx/ui/trade/bottomsheet/close_order_confirm/close_order_confirm_event.dart';
import 'package:iginx/ui/trade/bottomsheet/close_order_confirm/close_order_confirm_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CloseOrderConfirmBottomSheet extends StatefulWidget {
  static Future<bool?> show({
    required BuildContext context,
    required String positionId,
    required String targetPositionSize,
    required OrderType orderType,
    String? limitPrice,
    OrderWay? orderWay,
  }) {
    return UiBottomSheet.showBottomSheet<bool>(
      context: context,
      title: context.text.trade_close_order_confirm,
      child: CloseOrderConfirmBottomSheet(
        positionId: positionId,
        targetPositionSize: targetPositionSize,
        orderType: orderType,
        orderWay: orderWay,
        limitPrice: limitPrice,
      ),
      maxHeightFactor: 0.5,
    );
  }

  final String positionId;
  final String targetPositionSize;
  final String? limitPrice;
  final OrderType orderType;
  final OrderWay? orderWay;

  const CloseOrderConfirmBottomSheet({
    super.key,
    required this.positionId,
    required this.targetPositionSize,
    required this.orderType,
    this.orderWay,
    this.limitPrice,
  });

  @override
  State<StatefulWidget> createState() => _CloseOrderConfirmBottomSheetState();
}

class _CloseOrderConfirmBottomSheetState extends State<CloseOrderConfirmBottomSheet> {
  bool isDontShowAgainChecked = false;
  bool _hasPopped = false; // 添加标志防止重复弹出

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CloseOrderConfirmBloc>(
      create: (context) => getIt<CloseOrderConfirmBloc>()
        ..add(CloseOrderConfirmEvent.initialize(widget.positionId, widget.targetPositionSize, widget.limitPrice)),
      child: BlocListener<CloseOrderConfirmBloc, CloseOrderConfirmState>(
        listener: (context, state) {
          if (state is Loaded && !_hasPopped) {
            if (state.message != null) {
              context.showToast(state.message!);
              if (state.message?.type == CloseOrderConfirmMessageType.successSubmitCloseOrder) {
                _safelyPop(context);
              }
            } else if (state.isClosed) {
              _safelyPop(context);
            }
          }
        },
        child: BlocBuilder<CloseOrderConfirmBloc, CloseOrderConfirmState>(
          builder: (context, state) {
            if (state is! Loaded) {
              return const Center(child: CircularProgressIndicator());
            }

            return SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      (state.position.pairLogo).toImage(width: 24.w, height: 24.w),
                      UiSizeBox.gapHorizontal(8.w),
                      ("${state.position.symbol ?? ""}/${state.position.coinName ?? ""}").toText2(
                        context.ts.label.sp14.w600.style,
                      ),
                      UiSizeBox.gapHorizontal(8.w),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
                        decoration: BoxDecoration(
                          color: OrderWayUtils.isLongByType(state.position.side)
                              ? context.themeColors.main
                              : context.themeColors.red,
                          borderRadius: BorderRadius.circular(2.w),
                        ),
                        alignment: Alignment.center,
                        child: "${NumberUtils.round(state.position.leverage ?? "0", precision: 1)}x".toText(
                          ColorName.white,
                          12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      UiSizeBox.gapHorizontal(8.w),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
                        decoration: BoxDecoration(
                          color: ColorName.ff242424,
                          borderRadius: BorderRadius.circular(2.w),
                        ),
                        alignment: Alignment.center,
                        child: PositionTypeUtils.getTextForType(
                                context, PositionTypeUtils.convert(state.position.marginType))
                            .toText(
                          ColorName.white,
                          12.sp,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  UiSizeBox.gapVertical(12.w),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      context.text.trade_basic_mode_position_size.toText2(context.ts.label.sp12.w500.style),
                      NumberUtils.formatThousandSeparator(
                        NumberUtils.formatFixed(widget.targetPositionSize),
                        symbol: "\$",
                      ).toText2(context.ts.labelValue.sp12.w500.style),
                    ],
                  ),
                  UiSizeBox.gapVertical(14.w),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      "${context.text.trade_close_order_confirm_close_price}(USDT)"
                          .toText2(context.ts.label.sp12.w500.style),
                      PriceText(
                        state.position.pairId ?? "",
                        OrderTypeUtils.isLimit(widget.orderType) ? state.limitPrice : state.indexPrice,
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
                      OrderTypeUtils.getTextForType(context, widget.orderType)
                          .toText2(context.ts.labelValue.sp12.w500.style),
                    ],
                  ),
                  UiSizeBox.gapVertical(14.w),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      context.text.trade_close_order_confirm_pnl.toText2(context.ts.label.sp12.w500.style),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          NumberUtils.formatFixed(state.pnl).toText(
                            NumberUtils.isGreaterOrEqualToZero(state.pnl)
                                ? context.themeColors.main
                                : context.themeColors.red,
                            12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          "(${NumberUtils.formatFixed(state.roi)}%)".toText(
                            NumberUtils.isGreaterOrEqualToZero(state.pnl)
                                ? context.themeColors.main
                                : context.themeColors.red,
                            12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ],
                      ),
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
                        ),
                        UiSizeBox.gapHorizontal(6.w),
                        context.text.trade_open_order_confirm_dont_show_again
                            .toText(ColorName.white, 14.sp, fontWeight: FontWeight.w500),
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
                            child: context.text.trade_cancel.toText2(context.ts.btnTextCancel.sp14.w600.style),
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
                                  return context.themeColors.red;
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
                            onPressed: state.isExecuting || NumberUtils.isZero(widget.targetPositionSize)
                                ? null
                                : () {
                                    if (isDontShowAgainChecked) {
                                      context
                                          .read<CloseOrderConfirmBloc>()
                                          .add(CloseOrderConfirmEvent.saveDontShowCloseOrderConfirm());
                                    }

                                    context.read<CloseOrderConfirmBloc>().add(
                                        CloseOrderConfirmEvent.submitCloseOrder(widget.orderWay, widget.orderType));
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
      ),
    );
  }

  void _safelyPop(BuildContext context) {
    if (!_hasPopped && mounted) {
      _hasPopped = true;
      Navigator.of(context).pop(isDontShowAgainChecked);
    }
  }
}
