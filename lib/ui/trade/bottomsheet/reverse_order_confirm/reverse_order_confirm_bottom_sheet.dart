import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/image_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/core/utils/order_way_utils.dart';
import 'package:iginx/core/utils/position_type_utils.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_bottom_sheet.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/common/widgets/debounced_elevated_button.dart';
import 'package:iginx/ui/common/widgets/price_text.dart';
import 'package:iginx/ui/trade/bottomsheet/reverse_order_confirm/reverse_order_confirm_bloc.dart';
import 'package:iginx/ui/trade/bottomsheet/reverse_order_confirm/reverse_order_confirm_event.dart';
import 'package:iginx/ui/trade/bottomsheet/reverse_order_confirm/reverse_order_confirm_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReverseOrderConfirmBottomSheet extends StatefulWidget {
  static Future<bool?> show({
    required BuildContext context,
    required String positionId,
    required String positionSize,
  }) {
    return UiBottomSheet.showBottomSheet<bool>(
      context: context,
      title: context.text.trade_reverse_order_confirm,
      child: ReverseOrderConfirmBottomSheet(
        positionId: positionId,
        positionSize: positionSize,
      ),
      maxHeightFactor: 0.5,
    );
  }

  final String positionId;
  final String positionSize;
  final OrderWay? orderWay;

  const ReverseOrderConfirmBottomSheet({
    super.key,
    required this.positionId,
    required this.positionSize,
    this.orderWay,
  });

  @override
  State<StatefulWidget> createState() => _ReverseOrderConfirmBottomSheetState();
}

class _ReverseOrderConfirmBottomSheetState extends State<ReverseOrderConfirmBottomSheet> {
  bool isDontShowAgainChecked = false;
  bool _hasPopped = false; // 添加标志防止重复弹出

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ReverseOrderConfirmBloc>(
      create: (context) => getIt<ReverseOrderConfirmBloc>()
        ..add(ReverseOrderConfirmEvent.initialize(widget.positionId, widget.positionSize)),
      child: BlocListener<ReverseOrderConfirmBloc, ReverseOrderConfirmState>(
        listener: (context, state) {
          if (state is Loaded && !_hasPopped) {
            if (state.message != null) {
              context.showToast(state.message!);
              if (state.message?.type == ReverseOrderConfirmMessageType.successSubmitReverseOrder) {
                _safelyPop(context);
              }
            } else if (state.isClosed) {
              _safelyPop(context);
            }
          }
        },
        child: BlocBuilder<ReverseOrderConfirmBloc, ReverseOrderConfirmState>(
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
                          color: context.themeColors.btnBgCancel,
                          borderRadius: BorderRadius.circular(2.w),
                        ),
                        alignment: Alignment.center,
                        child: PositionTypeUtils.getTextForType(
                                context, PositionTypeUtils.convert(state.position.marginType))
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
                      NumberUtils.formatThousandSeparator(
                        NumberUtils.formatFixed(state.positionSize),
                        symbol: "\$",
                      ).toText2(context.ts.labelValue.sp12.w500.style),
                    ],
                  ),
                  UiSizeBox.gapVertical(14.w),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      "${context.text.trade_close_reverse_confirm_price}(USDT)"
                          .toText2(context.ts.label.sp12.w500.style),
                      PriceText(
                        state.position.pairId ?? "",
                        state.indexPrice,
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
                      context.text.order_type_reverse.toText(ColorName.white, 12.sp, fontWeight: FontWeight.w500),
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
                            style: ElevatedButton.styleFrom(
                              backgroundColor: context.themeColors.btnBgCancel,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                            ),
                            onPressed: state.isExecuting
                                ? null
                                : () {
                                    Navigator.of(context).pop();
                                  },
                            child: context.text.trade_cancel.toText2(context.ts.labelValue.sp14.w600.style),
                          ),
                        ),
                        UiSizeBox.gapHorizontal(10.w),
                        Expanded(
                          child: DebouncedElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: context.themeColors.main,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                            ),
                            onPressed: state.isExecuting
                                ? null
                                : () {
                                    if (isDontShowAgainChecked) {
                                      context
                                          .read<ReverseOrderConfirmBloc>()
                                          .add(ReverseOrderConfirmEvent.saveDontShowReverseOrderConfirm());
                                    }

                                    context
                                        .read<ReverseOrderConfirmBloc>()
                                        .add(ReverseOrderConfirmEvent.submitReverseOrder(widget.positionId));
                                  },
                            child: context.text.trade_confirm.toText2(context.ts.btnTextOpenLong.sp14.w600.style),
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
