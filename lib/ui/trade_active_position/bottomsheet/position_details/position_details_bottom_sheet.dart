import 'package:iginx/core/constants.dart';
import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/image_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/fee_mode_utils.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/core/utils/order_type_utils.dart';
import 'package:iginx/core/utils/order_way_utils.dart';
import 'package:iginx/core/utils/position_type_utils.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_bottom_sheet.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/common/widgets/price_text.dart';
import 'package:iginx/ui/settings/bloc/account_bloc.dart';
import 'package:iginx/ui/trade/bottomsheet/close_order_confirm/close_order_confirm_bottom_sheet.dart';
import 'package:iginx/ui/trade/bottomsheet/share_position/share_position_bottom_sheet.dart';
import 'package:iginx/ui/trade/dialog/roi_calculator_dialog.dart';
import 'package:iginx/ui/trade_active_position/bottomsheet/position_details/position_detail_bloc.dart';
import 'package:iginx/ui/trade_active_position/bottomsheet/position_details/position_detail_event.dart';
import 'package:iginx/ui/trade_active_position/bottomsheet/position_details/position_detail_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PositionDetailsBottomSheet extends StatefulWidget {
  static show(
    BuildContext context,
    String? positionId,
  ) {
    if (positionId.isNullOrEmpty()) return;

    UiBottomSheet.showBottomSheet<String?>(
      context: context,
      title: context.text.trade_position_detail,
      child: PositionDetailsBottomSheet(positionId: positionId!),
    );
  }

  final String positionId;

  const PositionDetailsBottomSheet({super.key, required this.positionId});

  @override
  State<StatefulWidget> createState() => _PositionDetailsBottomSheetState();
}

class _PositionDetailsBottomSheetState extends State<PositionDetailsBottomSheet> {
  final TextEditingController closePositionPercentageTextController = TextEditingController(text: "100");

  @override
  void dispose() {
    closePositionPercentageTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PositionDetailBloc>(
      create: (_) => getIt<PositionDetailBloc>()..add(PositionDetailEvent.initialize(positionId: widget.positionId)),
      child: BlocListener<PositionDetailBloc, PositionDetailState>(
        listener: (context, state) {
          if (state is! Loaded) return;

          if (state.message != null) {
            context.showToast(state.message, extra: state.message?.extra);
          }
        },
        child: BlocBuilder<PositionDetailBloc, PositionDetailState>(
          builder: (context, positionState) {
            if (positionState is Initial) {
              return Center(child: CircularProgressIndicator());
            }

            final currentState = positionState as Loaded;
            final uiNeedShowParams = currentState.uiNeedShowParams;
            final positionItem = uiNeedShowParams.positionItem;

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            positionItem.pairLogo
                                .ifNullOrEmpty("")
                                .toImage(width: 28.w, height: 28.w, fit: BoxFit.cover),
                            UiSizeBox.gapHorizontal(8.w),
                            "${positionItem.symbol}/${positionItem.coinName}"
                                .toText(ColorName.white, 16.sp, fontWeight: FontWeight.w500),
                            UiSizeBox.gapHorizontal(4.w),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
                              decoration: BoxDecoration(
                                color: OrderWayUtils.isLongByType(positionItem.side) ? ColorName.main : ColorName.red,
                                borderRadius: BorderRadius.circular(8.w),
                              ),
                              alignment: Alignment.center,
                              child: "${NumberUtils.round(positionItem.leverage.ifNullOrEmpty("0"), precision: 1)}x"
                                  .toText(ColorName.white, 12.sp, fontWeight: FontWeight.w400),
                            ),
                            UiSizeBox.gapHorizontal(4.w),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
                              decoration: BoxDecoration(
                                color: ColorName.ff242424,
                                borderRadius: BorderRadius.circular(8.w),
                              ),
                              alignment: Alignment.center,
                              child: PositionTypeUtils.getTextForType(
                                      context, PositionTypeUtils.convert(positionItem.marginType))
                                  .toText(
                                ColorName.white,
                                12.sp,
                                fontWeight: FontWeight.w400,
                              ),
                            )
                          ],
                        ),
                        UiSizeBox.gapVertical(16.w),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            context.text.trade_position_detail_pnl_roe
                                .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                            if (uiNeedShowParams.isHolding) ...[
                              context.text.trade_position_detail_size
                                  .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                            ] else ...[
                              context.text.trade_position_detail_status
                                  .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                            ],
                          ],
                        ),
                        if (uiNeedShowParams.isHolding) UiSizeBox.gapVertical(8.w),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                "\$${NumberUtils.formatFixed(uiNeedShowParams.pnl)}(${NumberUtils.formatFixed(uiNeedShowParams.roi)}%)"
                                    .toText(
                                  NumberUtils.compareStringNumbers(uiNeedShowParams.pnl, "0") == CompareResult.less
                                      ? ColorName.red
                                      : ColorName.main,
                                  14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                                UiSizeBox.gapHorizontal(4.w),
                                if (FeeModeUtils.isProfitShare(FeeModeUtils.convert(positionItem.feeMode))) ...[
                                  InkWell(
                                    child: Assets.images_icons_ic_trade_warning.svg(
                                      width: 16.w,
                                      height: 16.w,
                                      fit: BoxFit.cover,
                                    ),
                                    onTap: () {
                                      if (positionItem.coinName.isNullOrEmpty() ||
                                          positionItem.symbol.isNullOrEmpty()) {
                                        return;
                                      }

                                      RoiCalculatorDialog.show(
                                        context,
                                        coinName: positionItem.coinName!,
                                        symbolName: positionItem.symbol!,
                                      );
                                    },
                                  ),
                                ]
                              ],
                            ),
                            if (uiNeedShowParams.isHolding) ...[
                              PriceText(
                                positionItem.coinCode,
                                positionItem.holdSize,
                                color: ColorName.white,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                needDollarSymbol: true,
                                priceMode: PriceMode.balance,
                              ),
                            ] else ...[
                              context.text.trade_position_detail_closed
                                  .toText(ColorName.red, 12.sp, fontWeight: FontWeight.w400),
                            ],
                          ],
                        ),
                        if (uiNeedShowParams.isHolding) ...[
                          UiSizeBox.gapVertical(16.w),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              context.text.trade_position_detail_collateral
                                  .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                              context.text.trade_position_detail_tp_sl
                                  .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                            ],
                          ),
                          UiSizeBox.gapVertical(6.w),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  positionItem.coinLogo
                                      .ifNullOrEmpty("")
                                      .toImage(width: 20.w, height: 20.w, fit: BoxFit.cover),
                                  UiSizeBox.gapHorizontal(4.w),
                                  (NumberUtils.isZero(positionItem.im)
                                          ? "--"
                                          : NumberUtils.formatThousandSeparator(
                                              positionItem.im ?? "--",
                                              decimalDigits: NumberUtils.getDecimalPlaces(positionItem.im ?? "0"),
                                            ))
                                      .toText(
                                    ColorName.white,
                                    14.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  if (PositionTypeUtils.isIsolated(
                                      PositionTypeUtils.convert(positionItem.marginType))) ...[
                                    UiSizeBox.gapHorizontal(4.w),
                                    InkWell(
                                      child: Assets.images_icons_ic_edit.svg(
                                        width: 16.w,
                                        height: 16.w,
                                        fit: BoxFit.cover,
                                        colorFilter: ColorFilter.mode(ColorName.white, BlendMode.srcIn),
                                      ),
                                      onTap: () {
                                        // AdjustCollateralBottomSheet.show(context);
                                      },
                                    ),
                                  ]
                                ],
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  InkWell(
                                    child: Assets.images_icons_ic_edit.svg(
                                      width: 16.w,
                                      height: 16.w,
                                      fit: BoxFit.cover,
                                      colorFilter: ColorFilter.mode(ColorName.white, BlendMode.srcIn),
                                    ),
                                    onTap: () {
                                      // UpdatePositionTpSlBottomSheet.show(context);
                                    },
                                  ),
                                  UiSizeBox.gapHorizontal(4.w),
                                  if (!NumberUtils.isZero(positionItem.tpPrice) ||
                                      !NumberUtils.isZero(positionItem.slPrice)) ...[
                                    PriceText(
                                      positionItem.pairId,
                                      positionItem.tpPrice,
                                      color: ColorName.main,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      priceMode: PriceMode.price,
                                      enablePrecisionOptimization: true,
                                    ),
                                    UiSizeBox.gapHorizontal(1.w),
                                    "/".toText(ColorName.white, 14.sp, fontWeight: FontWeight.w500),
                                    UiSizeBox.gapHorizontal(1.w),
                                    PriceText(
                                      positionItem.pairId,
                                      positionItem.slPrice,
                                      color: ColorName.red,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w500,
                                      priceMode: PriceMode.price,
                                      enablePrecisionOptimization: true,
                                    ),
                                  ] else ...[
                                    "--".toText(ColorName.white, 12.sp, fontWeight: FontWeight.w500),
                                  ],
                                ],
                              )
                            ],
                          ),
                          UiSizeBox.gapVertical(16.w),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              context.text.trade_position_detail_entry_price
                                  .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                              context.text.trade_position_detail_funding_fee
                                  .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                            ],
                          ),
                          UiSizeBox.gapVertical(8.w),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              PriceText(
                                positionItem.pairId,
                                positionItem.holdAv,
                                color: ColorName.white,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                priceMode: PriceMode.price,
                                enablePrecisionOptimization: true,
                              ),
                              uiNeedShowParams.fundingFee.toText(
                                ColorName.white,
                                14.sp,
                                fontWeight: FontWeight.w500,
                              )
                            ],
                          ),
                          UiSizeBox.gapVertical(16.w),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              context.text.trade_position_detail_index_price
                                  .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                              context.text.trade_position_detail_liq_price
                                  .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                            ],
                          ),
                          UiSizeBox.gapVertical(8.w),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              PriceText(
                                positionItem.pairId,
                                uiNeedShowParams.indexPrice,
                                color: ColorName.white,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                priceMode: PriceMode.price,
                                enablePrecisionOptimization: true,
                              ),
                              PriceText(
                                positionItem.pairId,
                                positionItem.liqPrice,
                                color: ColorName.white,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                priceMode: PriceMode.price,
                                enablePrecisionOptimization: true,
                              )
                            ],
                          ),
                          UiSizeBox.gapVertical(12.w),
                          Row(
                            children: [
                              InkWell(
                                borderRadius: BorderRadius.circular(12.w),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12.w),
                                    color: ColorName.ff242424,
                                  ),
                                  height: 32.w,
                                  width: 100.w,
                                  alignment: Alignment.center,
                                  child: context.text.trade_position_detail_reverse
                                      .toText(ColorName.white, 14.sp, fontWeight: FontWeight.w500),
                                ),
                                onTap: () {
                                  context.read<PositionDetailBloc>().add(PositionDetailEvent.reverse());
                                },
                              ),
                              Spacer(),
                              InkWell(
                                child: context.text.trade_position_detail_market
                                    .toText(ColorName.main, 14.sp, fontWeight: FontWeight.w500),
                                onTap: () async {
                                  if (uiNeedShowParams.isShowOrderConfirm) {
                                    final isNotShowAgain = await CloseOrderConfirmBottomSheet.show(
                                      context: context,
                                      positionId: widget.positionId,
                                      targetPositionSize: NumberUtils.multiply(
                                        positionItem.holdSize ?? "0",
                                        NumberUtils.divide(closePositionPercentageTextController.text, "100"),
                                      ),
                                      orderType: OrderType.market,
                                    );
                                    if (isNotShowAgain == true && context.mounted) {
                                      context
                                          .read<PositionDetailBloc>()
                                          .add(PositionDetailEvent.disableShowOrderConfirm());
                                    }
                                  } else {
                                    context.read<PositionDetailBloc>().add(
                                        PositionDetailEvent.closePosition(closePositionPercentageTextController.text));
                                  }
                                },
                              ),
                              UiSizeBox.gapHorizontal(8.w),
                              SizedBox(
                                height: 24.w,
                                width: 60.w,
                                child: TextField(
                                  controller: closePositionPercentageTextController,
                                  keyboardType: TextInputType.number,
                                  textAlignVertical: TextAlignVertical.center,
                                  decoration: InputDecoration(
                                    filled: false,
                                    suffixIcon: "%".toText(
                                      ColorName.ff929292,
                                      12.sp,
                                      fontWeight: FontWeight.w400,
                                      textAlign: TextAlign.center,
                                    ),
                                    suffixIconConstraints: BoxConstraints(
                                      minWidth: 22.w,
                                      minHeight: 12.w,
                                      maxWidth: 22.w,
                                      maxHeight: 12.w,
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: ColorName.main, width: 1.w),
                                      borderRadius: BorderRadius.circular(12.w),
                                    ),
                                    border: OutlineInputBorder(
                                      borderSide: BorderSide(color: ColorName.main, width: 1.w),
                                      borderRadius: BorderRadius.circular(12.w),
                                    ),
                                    contentPadding: EdgeInsets.symmetric(horizontal: 8.w),
                                  ),
                                  style: UiText.textStyle(ColorName.white, 12.sp, fontWeight: FontWeight.w500),
                                  maxLines: 1,
                                ),
                              )
                            ],
                          ),
                          UiSizeBox.gapVertical(16.w),
                        ],
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  height: 42.w,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorName.main,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                      textStyle: UiText.textStyle(ColorName.white, 14.sp, fontWeight: FontWeight.w600),
                    ),
                    onPressed: () {
                      if (uiNeedShowParams.isHolding) {
                        SharePositionBottomSheet.show(
                          context: context,
                          username: context.read<AccountBloc>().state.accountInfo.userName!,
                          mode: SharePositionMode.activePosition,
                          pairId: positionItem.pairId!,
                          pairLogo: positionItem.pairLogo!,
                          coinCode: positionItem.coinCode!,
                          coinLogo: positionItem.coinLogo!,
                          symbol: positionItem.symbol!,
                          coinName: CoinCodeConstants.usdt_name,
                          leverage: positionItem.leverage!,
                          orderWay: positionItem.side!,
                          indexPrice: currentState.uiNeedShowParams.indexPrice,
                          entryPrice: positionItem.holdAv!,
                          roi: currentState.uiNeedShowParams.roi,
                        );
                      } else {
                        Navigator.of(context).pop();
                      }
                    },
                    child: uiNeedShowParams.isHolding
                        ? context.text.trade_position_detail_share
                            .toText(ColorName.white, 14.sp, fontWeight: FontWeight.w600)
                        : context.text.trade_position_detail_i_know
                            .toText(ColorName.white, 14.sp, fontWeight: FontWeight.w600),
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
