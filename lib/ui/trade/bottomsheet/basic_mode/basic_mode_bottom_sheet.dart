import 'package:ignix/core/constants.dart';
import 'package:ignix/core/env.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/image_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/fee_mode_utils.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/core/utils/open_order_type_utils.dart';
import 'package:ignix/core/utils/order_type_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/core/utils/position_mode_utils.dart';
import 'package:ignix/core/utils/position_type_utils.dart';
import 'package:ignix/core/utils/tpsl_type_utils.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/bloc/auth/auth_bloc.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/widgets/debounced_elevated_button.dart';
import 'package:ignix/ui/common/widgets/network_latency_check_mixin.dart';
import 'package:ignix/ui/common/widgets/number_seek_bar_widget.dart';
import 'package:ignix/ui/common/widgets/number_text_field/number_input_formatters.dart';
import 'package:ignix/ui/common/widgets/number_text_field/number_text_field_widget.dart';
import 'package:ignix/ui/common/widgets/price_text.dart';
import 'package:ignix/ui/login_with_enter_email/login_with_enter_email_screen.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:ignix/ui/settings_preference/bloc/language/language_bloc.dart';
import 'package:ignix/ui/trade/bloc/trade_bloc.dart';
import 'package:ignix/ui/trade/bloc/trade_event.dart';
import 'package:ignix/ui/trade/bloc/trade_state.dart';
import 'package:ignix/ui/trade/bottomsheet/adjust_leverage/adjust_leverage_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/close_order_confirm/close_order_confirm_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/collateral_selector/collateral_selector_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/margin_mode/margin_mode_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/open_order_confirm/open_order_confirm_bottom_sheet.dart';
import 'package:ignix/ui/trade/bottomsheet/position_mode/position_mode_bottom_sheet.dart';
import 'package:ignix/ui/trade/widget/popup_open_order_position_size_or_collateral_value_selector.dart';
import 'package:ignix/ui/trade/widget/popup_price_pnl_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BasicModeBottomSheet extends StatefulWidget {
  static Future<String?> show(BuildContext context) {
    return UiBottomSheet.showBottomSheet(
      context: context,
      child: BlocProvider.value(
        value: context.read<TradeBloc>(),
        child: BasicModeBottomSheet(),
      ),
      maxHeightFactor: 0.75,
    );
  }

  const BasicModeBottomSheet({super.key});

  @override
  State<StatefulWidget> createState() => _BasicModeBottomSheetState();
}

class _BasicModeBottomSheetState extends State<BasicModeBottomSheet> with NetworkLatencyCheckMixin {
  bool _isTpSlChecked = false;

  bool _isOpenMode = true;

  final GlobalKey keyProfit = GlobalKey();
  final GlobalKey keyLoss = GlobalKey();
  final GlobalKey keyOpenOrderType = GlobalKey();

  final TextEditingController limitPriceTextController = TextEditingController();
  final TextEditingController collateralTextController = TextEditingController();
  final TextEditingController takeProfitTextController = TextEditingController();
  final TextEditingController stopLossTextController = TextEditingController();
  final TextEditingController closePositionTextController = TextEditingController();

  final FocusNode _limitPriceFocusNode = FocusNode();
  final FocusNode _collateralFocusNode = FocusNode();
  final FocusNode _takeProfitFocusNode = FocusNode();
  final FocusNode _stopLossFocusNode = FocusNode();
  final FocusNode _closePositionFocusNode = FocusNode();

  double? _openOrderSeekBarValue;

  @override
  void initState() {
    final state = context.read<TradeBloc>().state;

    final openOrderSeekBarMinValue = _getOpenOrderSeekBarMinValue(state).toDouble();
    final currentOpenOrderSeekBarValue = double.tryParse(state.userEnterOrderParams?.collateralAmountOfU ?? "0") ?? 0;
    if (currentOpenOrderSeekBarValue >= openOrderSeekBarMinValue && openOrderSeekBarMinValue != 0) {
      _openOrderSeekBarValue = currentOpenOrderSeekBarValue;
    }

    limitPriceTextController.text = NumberInputFormatter.formatValue(
      NumberUtils.formatFixed(
        state.userEnterOrderParams?.limitOrderPrice ?? "",
        precision: state.uiNeedShowParams?.pairInfo?.priceDecimal ?? DecimalConfigConstants.defaultPriceDecimal,
      ),
      limitPriceTextController,
      NumberInputType.positive,
    );

    collateralTextController.text = NumberInputFormatter.formatValue(
      NumberUtils.formatFixed(
        state.userEnterOrderParams?.collateralAmountOfU ?? TradeConfigConstants.defaultCollateralAmountOfU,
        precision: DecimalConfigConstants.defaultBalanceDecimal,
      ),
      collateralTextController,
      NumberInputType.positive,
    );

    closePositionTextController.text = NumberInputFormatter.formatValue(
      state.userEnterOrderParams?.closePositionSize ?? "",
      closePositionTextController,
      NumberInputType.positive,
    );
    super.initState();
  }

  @override
  void deactivate() {
    // 在 widget 被销毁前清理状态，避免在 dispose 中使用 context
    if (mounted) {
      context.read<TradeBloc>().add(TradeEvent.updateTakeProfit(""));
      context.read<TradeBloc>().add(TradeEvent.updateStopLoss(""));
      context.read<TradeBloc>().add(TradeEvent.updateClosePositionSize(""));
    }
    super.deactivate();
  }

  @override
  void dispose() {
    limitPriceTextController.dispose();
    collateralTextController.dispose();
    takeProfitTextController.dispose();
    stopLossTextController.dispose();
    closePositionTextController.dispose();

    super.dispose();
  }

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
          if (state.uiNeedShowParams == null || state.userEnterOrderParams == null) {
            return Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18.w),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18.w),
                            border: Border.all(color: ColorName.ff242424, width: 1.w),
                          ),
                          height: 36.w,
                          alignment: Alignment.center,
                          child: PositionTypeUtils.getTextForType(
                                  context, state.userEnterOrderParams?.positionType ?? PositionType.isolated)
                              .toText(ColorName.main, 14.sp, fontWeight: FontWeight.w500),
                        ),
                        onTap: () {
                          MarginModeBottomSheet.show(
                              context, state.userEnterOrderParams?.positionType ?? PositionType.isolated);
                        },
                      ),
                    ),
                    UiSizeBox.gapHorizontal(8.w),
                    Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18.w),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18.w),
                            border: Border.all(color: ColorName.ff242424, width: 1.w),
                          ),
                          height: 36.w,
                          alignment: Alignment.center,
                          child: "${state.userEnterOrderParams?.leverage ?? TradeConfigConstants.defaultLeverage}x"
                              .toText(ColorName.main, 14.sp, fontWeight: FontWeight.w500),
                        ),
                        onTap: () async {
                          final newLeverage = await AdjustLeverageBottomSheet.show(
                              context, state.userEnterOrderParams?.leverage ?? TradeConfigConstants.defaultLeverage);
                          if (newLeverage != null && context.mounted) {
                            context.read<TradeBloc>().add(TradeEvent.updateLeverage(newLeverage));
                          }
                        },
                      ),
                    ),
                    UiSizeBox.gapHorizontal(8.w),
                    Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18.w),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18.w),
                            border: Border.all(color: ColorName.ff242424, width: 1.w),
                          ),
                          height: 36.w,
                          alignment: Alignment.center,
                          child: PositionModeUtils.getTextForMode(
                                  context, state.userEnterOrderParams?.positionMode ?? PositionMode.oneWay)
                              .toText(ColorName.main, 14.sp, fontWeight: FontWeight.w500),
                        ),
                        onTap: () {
                          PositionModeBottomSheet.show(
                              context, state.userEnterOrderParams?.positionMode ?? PositionMode.oneWay);
                        },
                      ),
                    ),
                  ],
                ),
                UiSizeBox.gapVertical(12.w),
                SizedBox(
                  height: 32.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      context.text.fee_mode.toText(ColorName.white, 14.sp, fontWeight: FontWeight.w500),
                      Container(
                        padding: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                          color: ColorName.ff121212,
                          borderRadius: BorderRadius.circular(16.w),
                        ),
                        height: 32.w,
                        child: Row(
                          children: [
                            InkWell(
                              onTap: () {
                                WebviewScreenRoute(
                                  uri: Uri.parse(
                                    "${Env.howItWorksUrl}?l=${context.read<LanguageBloc>().state.languageCode}",
                                  ),
                                ).push(context);
                              },
                              child: Assets.images_icons_ic_trade_warning
                                  .svg(width: 16.w, height: 16.w, fit: BoxFit.cover),
                            ),
                            UiSizeBox.gapHorizontal(4.w),
                            InkWell(
                              borderRadius: BorderRadius.circular(12.w),
                              onTap: () {
                                context.read<TradeBloc>().add(TradeEvent.updateFeeMode(FeeMode.profitShare));
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.w),
                                decoration: BoxDecoration(
                                  color: FeeModeUtils.isProfitShare(state.userEnterOrderParams?.feeMode)
                                      ? ColorName.main
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12.w),
                                ),
                                alignment: Alignment.center,
                                child: context.text.fee_mode_pnl.toText(
                                  FeeModeUtils.isProfitShare(state.userEnterOrderParams?.feeMode)
                                      ? ColorName.white
                                      : ColorName.ff929292,
                                  14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            InkWell(
                              borderRadius: BorderRadius.circular(12.w),
                              onTap: () {
                                context.read<TradeBloc>().add(TradeEvent.updateFeeMode(FeeMode.flat));
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.w),
                                decoration: BoxDecoration(
                                  color: FeeModeUtils.isFlat(state.userEnterOrderParams?.feeMode)
                                      ? ColorName.main
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12.w),
                                ),
                                alignment: Alignment.center,
                                child: context.text.fee_mode_flat.toText(
                                  FeeModeUtils.isFlat(state.userEnterOrderParams?.feeMode)
                                      ? ColorName.white
                                      : ColorName.ff929292,
                                  14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                if (_isOpenMode) ...[
                  UiSizeBox.gapVertical(14.5.w),
                  SizedBox(
                    height: 30.w,
                    child: Stack(
                      children: [
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Divider(
                            color: ColorName.ff242424,
                            height: 1.w,
                          ),
                        ),
                        Positioned(
                          top: 0,
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  context.read<TradeBloc>().add(TradeEvent.updateOrderType(OrderType.market));
                                },
                                child: Container(
                                  height: 30.w,
                                  alignment: Alignment.topCenter,
                                  decoration: BoxDecoration(
                                    border: OrderTypeUtils.isMarket(
                                            state.userEnterOrderParams?.orderType ?? OrderType.market)
                                        ? Border(
                                            bottom: BorderSide(color: ColorName.main, width: 2.w),
                                          )
                                        : null,
                                  ),
                                  child: context.text.trade_order_market_order.toText(
                                    OrderTypeUtils.isMarket(state.userEnterOrderParams?.orderType ?? OrderType.market)
                                        ? ColorName.white
                                        : ColorName.ff929292,
                                    14.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              UiSizeBox.gapHorizontal(16.w),
                              InkWell(
                                onTap: () {
                                  context.read<TradeBloc>().add(TradeEvent.updateOrderType(OrderType.limit));
                                },
                                child: Container(
                                  height: 30.w,
                                  alignment: Alignment.topCenter,
                                  decoration: BoxDecoration(
                                    border:
                                        OrderTypeUtils.isLimit(state.userEnterOrderParams?.orderType ?? OrderType.limit)
                                            ? Border(
                                                bottom: BorderSide(color: ColorName.main, width: 2.w),
                                              )
                                            : null,
                                  ),
                                  child: context.text.trade_order_limit_order.toText(
                                    OrderTypeUtils.isLimit(state.userEnterOrderParams?.orderType ?? OrderType.limit)
                                        ? ColorName.white
                                        : ColorName.ff929292,
                                    14.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  )
                ],
                UiSizeBox.gapVertical(12.w),
                Container(
                  height: 36.w,
                  decoration: BoxDecoration(
                    color: ColorName.ff242424,
                    borderRadius: BorderRadius.circular(18.w),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _isOpenMode ? ColorName.main : ColorName.ff242424,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                            shadowColor: Colors.transparent,
                          ),
                          onPressed: () {
                            setState(() {
                              _isOpenMode = true;
                            });
                          },
                          child: context.text.trade_basic_mode_open.toText(
                            ColorName.white,
                            14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: !_isOpenMode ? ColorName.red : ColorName.ff242424,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                            shadowColor: Colors.transparent,
                          ),
                          onPressed: () {
                            setState(() {
                              _isOpenMode = false;
                            });
                          },
                          child: context.text.trade_basic_mode_close.toText(
                            ColorName.white,
                            14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                UiSizeBox.gapVertical(12.w),
                _isOpenMode ? _uiOpenState(state) : _uiCloseState(state),
                if (_isOpenMode) ...[
                  UiSizeBox.gapVertical(12.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      context.text.trade_basic_mode_order_detail
                          .toText(ColorName.main, 14.sp, fontWeight: FontWeight.w600),
                      UiSizeBox.gapVertical(16.w),
                      Row(
                        children: [
                          context.text.trade_basic_mode_position_size
                              .toText(ColorName.ff929292, 13.sp, fontWeight: FontWeight.w500),
                          Spacer(),
                          PriceText(
                            state.userEnterOrderParams?.collateralCoin?.coinCode ?? "",
                            OpenOrderTypeUtils.isCollateral(state.userEnterOrderParams?.openOrderType)
                                ? NumberUtils.multiply(
                                    state.userEnterOrderParams?.collateralAmountOfU ?? "0",
                                    state.userEnterOrderParams?.leverage?.toString() ??
                                        TradeConfigConstants.defaultLeverage.toString(),
                                  )
                                : state.userEnterOrderParams?.collateralAmountOfU ?? "0",
                            needDollarSymbol: true,
                            color: ColorName.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            priceMode: PriceMode.price,
                          )
                        ],
                      ),
                      UiSizeBox.gapVertical(12.w),
                      Row(
                        children: [
                          "${context.text.trade_basic_mode_collateral_amount} (${state.userEnterOrderParams?.collateralCoin?.tokenName ?? ""})"
                              .toText(ColorName.ff929292, 13.sp, fontWeight: FontWeight.w500),
                          Spacer(),
                          PriceText(
                            state.userEnterOrderParams?.collateralCoin?.coinCode ?? "",
                            state.uiNeedShowParams?.collateralInfo?.collateralAmount.ifNullOrEmpty("--"),
                            color: ColorName.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            priceMode: PriceMode.price,
                          )
                        ],
                      ),
                      UiSizeBox.gapVertical(12.w),
                      if (FeeModeUtils.isProfitShare(state.userEnterOrderParams?.feeMode)) ...[
                        Row(
                          children: [
                            context.text
                                .trade_basic_mode_fee(state.userEnterOrderParams?.collateralCoin?.tokenName ?? "")
                                .toText(ColorName.ff929292, 13.sp, fontWeight: FontWeight.w500),
                            Spacer(),
                            "0".toText(ColorName.white, 12.sp, fontWeight: FontWeight.w500)
                          ],
                        )
                      ],
                      if (FeeModeUtils.isFlat(state.userEnterOrderParams?.feeMode)) ...[
                        Row(
                          children: [
                            context.text
                                .trade_basic_mode_flat_fee(state.userEnterOrderParams?.collateralCoin?.tokenName ?? "")
                                .toText(ColorName.ff929292, 13.sp, fontWeight: FontWeight.w500),
                            Spacer(),
                            (state.uiNeedShowParams?.collateralInfo?.flatFee.ifNullOrEmpty("--")).toText(
                              ColorName.white,
                              12.sp,
                              fontWeight: FontWeight.w500,
                            )
                          ],
                        ),
                        UiSizeBox.gapVertical(12.w),
                        Row(
                          children: [
                            context.text
                                .trade_basic_mode_slippage_fee(
                                    state.userEnterOrderParams?.collateralCoin?.tokenName ?? "")
                                .toText(ColorName.ff929292, 13.sp, fontWeight: FontWeight.w500),
                            Spacer(),
                            (state.uiNeedShowParams?.collateralInfo?.slippageFee.ifNullOrEmpty("--")).toText(
                              ColorName.white,
                              12.sp,
                              fontWeight: FontWeight.w500,
                            )
                          ],
                        ),
                      ] else ...[
                        UiSizeBox.gapVertical(25.w),
                      ]
                    ],
                  )
                ],
                UiSizeBox.gapVertical(12.w),
                if (!PositionTypeUtils.isIsolated(state.userEnterOrderParams?.positionType)) ...[
                  UiSizeBox.gapVertical(16.w),
                  context.text.trade_basic_mode_cross_margin_review
                      .toText(ColorName.main, 14.sp, fontWeight: FontWeight.w600),
                  UiSizeBox.gapVertical(16.w),
                  Row(
                    children: [
                      "${state.userEnterOrderParams?.collateralCoin?.tokenName.ifNullOrEmpty("")} ${context.text.trade_basic_mode_cross_margin_equity}"
                          .toText(
                        context.colorScheme.onSecondary,
                        12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      Spacer(),
                      ((state.uiNeedShowParams?.collateralInfo?.crossMarginReview?.marginEquity.isNullOrEmpty() ?? true)
                              ? "--"
                              : "\$${NumberUtils.formatFixed(state.uiNeedShowParams?.collateralInfo?.crossMarginReview?.marginEquity.ifNullOrEmpty("--"))}")
                          .toText(
                        ColorName.white,
                        12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  UiSizeBox.gapVertical(16.w),
                  Row(
                    children: [
                      "${state.userEnterOrderParams?.collateralCoin?.tokenName.ifNullOrEmpty("")} ${context.text.trade_basic_mode_cross_margin_upnl}"
                          .toText(
                        context.colorScheme.onSecondary,
                        12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      Spacer(),
                      ((state.uiNeedShowParams?.collateralInfo?.crossMarginReview?.marginUpnl.isNullOrEmpty() ?? true)
                              ? "--"
                              : "\$${NumberUtils.formatFixed(state.uiNeedShowParams?.collateralInfo?.crossMarginReview?.marginUpnl.ifNullOrEmpty("--"))}")
                          .toText(
                        ColorName.white,
                        12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  UiSizeBox.gapVertical(16.w),
                  Row(
                    children: [
                      "${state.userEnterOrderParams?.collateralCoin?.tokenName.ifNullOrEmpty("")} ${context.text.trade_basic_mode_cross_margin_leverage}"
                          .toText(
                        context.colorScheme.onSecondary,
                        12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      Spacer(),
                      ((state.uiNeedShowParams?.collateralInfo?.crossMarginReview?.marginLeverage.isNullOrEmpty() ??
                                  true)
                              ? "--"
                              : "${state.uiNeedShowParams?.collateralInfo?.crossMarginReview?.marginLeverage}x")
                          .toText(
                        ColorName.white,
                        12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  UiSizeBox.gapVertical(16.w),
                  Row(
                    children: [
                      "${state.userEnterOrderParams?.collateralCoin?.tokenName.ifNullOrEmpty("")} ${context.text.trade_basic_mode_margin_health}"
                          .toText(
                        context.colorScheme.onSecondary,
                        12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      Spacer(),
                      (state.uiNeedShowParams?.collateralInfo?.crossMarginReview?.marginHealth.ifNullOrEmpty("--") ??
                              "--")
                          .toText(
                        ColorName.red,
                        12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                  UiSizeBox.gapVertical(16.w),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _uiOpenState(TradeState state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (OrderTypeUtils.isLimit(state.userEnterOrderParams?.orderType)) ...[
          Container(
            decoration: BoxDecoration(
              color: ColorName.ff242424,
              borderRadius: BorderRadius.all(Radius.circular(21.w)),
            ),
            height: 36.w,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            alignment: Alignment.center,
            child: BlocListener<TradeBloc, TradeState>(
              listener: (context, state) {
                limitPriceTextController.text = state.uiNeedShowParams?.pairInfo?.limitOrderPriceForUi ?? "";
              },
              listenWhen: (previous, current) {
                return current.uiNeedShowParams?.pairInfo?.limitOrderPriceForUi !=
                    previous.uiNeedShowParams?.pairInfo?.limitOrderPriceForUi;
              },
              child: NumberTextFieldWidget(
                focusNode: _limitPriceFocusNode,
                precision: state.uiNeedShowParams?.pairInfo?.priceDecimal,
                hintText: context.text.trade_price,
                controller: limitPriceTextController,
                suffix: context.text.trade_usdt.toText(Colors.white, 12.sp, fontWeight: FontWeight.w500),
                onChanged: (value) {
                  context.read<TradeBloc>().add(TradeEvent.updateLimitOrderPrice(value));
                },
              ),
            ),
          ),
          UiSizeBox.gapVertical(12.w),
        ],
        Row(
          children: [
            Expanded(
              child: InkWell(
                borderRadius: BorderRadius.all(Radius.circular(21.w)),
                child: Container(
                  key: keyOpenOrderType,
                  decoration: BoxDecoration(
                    color: ColorName.ff242424,
                    borderRadius: BorderRadius.all(Radius.circular(21.w)),
                  ),
                  height: 36.w,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OpenOrderTypeUtils.getTextForType(context, state.userEnterOrderParams?.openOrderType)
                          .toText(ColorName.white, 12.sp, fontWeight: FontWeight.w500),
                      Spacer(),
                      Assets.images_icons_ic_trade_arrow_down.svg(width: 24.w, height: 24.w, fit: BoxFit.cover),
                    ],
                  ),
                ),
                onTap: () async {
                  final newOpenOrderType = await PopupOpenOrderPositionSizeOrCollateralValueSelector.show(
                    context,
                    keyOpenOrderType,
                    state.userEnterOrderParams?.openOrderType ?? OpenOrderType.positionSize,
                  );

                  if (newOpenOrderType != null && context.mounted) {
                    setState(() {
                      _openOrderSeekBarValue = null;
                    });
                    if (!mounted) return;
                    context.read<TradeBloc>().add(TradeEvent.updateOpenOrderType(newOpenOrderType));
                  }
                },
              ),
            ),
            UiSizeBox.gapHorizontal(12.w),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: ColorName.ff242424,
                  borderRadius: BorderRadius.all(Radius.circular(21.w)),
                ),
                height: 36.w,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                alignment: Alignment.center,
                child: BlocListener<TradeBloc, TradeState>(
                  listener: (context, state) {
                    collateralTextController.text = state.userEnterOrderParams?.collateralAmountOfU ?? "";
                  },
                  listenWhen: (previous, current) {
                    return current.userEnterOrderParams?.collateralAmountOfU !=
                        previous.userEnterOrderParams?.collateralAmountOfU;
                  },
                  child: NumberTextFieldWidget(
                    focusNode: _collateralFocusNode,
                    preventFirstZero: OpenOrderTypeUtils.isCollateral(state.userEnterOrderParams?.openOrderType),
                    precision: 6,
                    hintText: context.text.trade_amount,
                    controller: collateralTextController,
                    suffix: "USDT".toText(Colors.white, 12.sp, fontWeight: FontWeight.w500),
                    onChanged: (value) {
                      context.read<TradeBloc>().add(TradeEvent.updateCollateralAmountOfU(value));
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
        if (OpenOrderTypeUtils.isCollateral(state.userEnterOrderParams?.openOrderType)) ...[
          UiSizeBox.gapVertical(12.w),
          SizedBox(
            height: 32.w,
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.all(Radius.circular(16.w)),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(16.w)),
                        border: NumberUtils.compareStringNumbers(
                                    state.userEnterOrderParams?.collateralAmountOfU.ifNullOrEmpty("0"), "1") ==
                                CompareResult.equal
                            ? Border.all(color: ColorName.main, width: 1.w)
                            : Border.all(color: ColorName.ff121212, width: 1.w),
                      ),
                      height: 32.w,
                      alignment: Alignment.center,
                      child: "1".toText(ColorName.white, 12.sp, fontWeight: FontWeight.w500),
                    ),
                    onTap: () {
                      context.read<TradeBloc>().add(TradeEvent.updateCollateralAmountOfU("1"));
                    },
                  ),
                ),
                UiSizeBox.gapHorizontal(12.w),
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.all(Radius.circular(16.w)),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(16.w)),
                        border:
                            NumberUtils.compareStringNumbers(state.userEnterOrderParams?.collateralAmountOfU, "10") ==
                                    CompareResult.equal
                                ? Border.all(color: ColorName.main, width: 1.w)
                                : Border.all(color: ColorName.ff121212, width: 1.w),
                      ),
                      height: 32.w,
                      alignment: Alignment.center,
                      child: "10".toText(ColorName.white, 12.sp, fontWeight: FontWeight.w500),
                    ),
                    onTap: () {
                      context.read<TradeBloc>().add(TradeEvent.updateCollateralAmountOfU("10"));
                    },
                  ),
                ),
                UiSizeBox.gapHorizontal(12.w),
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.all(Radius.circular(16.w)),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(16.w)),
                        border:
                            NumberUtils.compareStringNumbers(state.userEnterOrderParams?.collateralAmountOfU, "20") ==
                                    CompareResult.equal
                                ? Border.all(color: ColorName.main, width: 1.w)
                                : Border.all(color: ColorName.ff121212, width: 1.w),
                      ),
                      height: 32.w,
                      alignment: Alignment.center,
                      child: "20".toText(ColorName.white, 12.sp, fontWeight: FontWeight.w500),
                    ),
                    onTap: () {
                      context.read<TradeBloc>().add(TradeEvent.updateCollateralAmountOfU("20"));
                    },
                  ),
                ),
                UiSizeBox.gapHorizontal(12.w),
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.all(Radius.circular(16.w)),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(16.w)),
                        border:
                            NumberUtils.compareStringNumbers(state.userEnterOrderParams?.collateralAmountOfU, "100") ==
                                    CompareResult.equal
                                ? Border.all(color: ColorName.main, width: 1.w)
                                : Border.all(color: ColorName.ff121212, width: 1.w),
                      ),
                      height: 32.w,
                      alignment: Alignment.center,
                      child: "100".toText(ColorName.white, 12.sp, fontWeight: FontWeight.w500),
                    ),
                    onTap: () {
                      context.read<TradeBloc>().add(TradeEvent.updateCollateralAmountOfU("100"));
                    },
                  ),
                ),
              ],
            ),
          )
        ],
        if (context.read<AuthBloc>().state.isLoggedIn &&
            _getOpenOrderSeekBarMinValue(state) != 0 &&
            _getOpenOrderSeekBarMaxValue(state) != 0) ...[
          UiSizeBox.gapVertical(12.w),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: NumberSeekBarWidget(
              min: _getOpenOrderSeekBarMinValue(state),
              max: _getOpenOrderSeekBarMaxValue(state),
              value: _openOrderSeekBarValue ?? _getOpenOrderSeekBarMinValue(state).toDouble(),
              onChange: (newValue) {
                setState(() {
                  _openOrderSeekBarValue = newValue;
                });
                context.read<TradeBloc>().add(TradeEvent.updateCollateralAmountOfU(newValue.toString()));
              },
            ),
          ),
        ],
        UiSizeBox.gapVertical(8.w),
        BlocBuilder<TradeBloc, TradeState>(
          builder: (BuildContext context, TradeState state) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                InkWell(
                  borderRadius: BorderRadius.all(Radius.circular(16.w)),
                  child: Container(
                    decoration: BoxDecoration(
                      color: ColorName.ff242424,
                      borderRadius: BorderRadius.all(Radius.circular(16.w)),
                    ),
                    height: 32.w,
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    constraints: BoxConstraints(minWidth: 140.w, minHeight: 32.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            (state.userEnterOrderParams?.collateralCoin?.tokenLogo ?? "")
                                .toImage(width: 20.w, height: 20.w, fit: BoxFit.cover, isCircle: true),
                            UiSizeBox.gapHorizontal(8.w),
                            (state.userEnterOrderParams?.collateralCoin?.tokenName ?? "--")
                                .toText(ColorName.white, 12.sp, fontWeight: FontWeight.w500),
                          ],
                        ),
                        Assets.images_icons_ic_trade_arrow_down.svg(width: 24.w, height: 24.w, fit: BoxFit.cover),
                      ],
                    ),
                  ),
                  onTap: () {
                    CollateralSelectorBottomSheet.show(context);
                  },
                ),
                Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        context.text.trade_basic_mode_available_collateral
                            .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                        UiSizeBox.gapHorizontal(2.w),
                        NumberUtils.formatThousandSeparator(
                          NumberUtils.formatFixed(
                            (PositionTypeUtils.isCross(state.userEnterOrderParams?.positionType)
                                    ? state.userEnterOrderParams?.collateralCoin?.crossBalance
                                    : state.userEnterOrderParams?.collateralCoin?.balance)
                                .ifNullOrEmpty("--"),
                          ),
                        ).toText(ColorName.white, 12.sp, fontWeight: FontWeight.w500),
                      ],
                    ),
                    UiSizeBox.gapVertical(8.w),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        context.text.trade_basic_mode_collateral_value
                            .toText(ColorName.ff929292, 12.sp, fontWeight: FontWeight.w400),
                        UiSizeBox.gapHorizontal(2.w),
                        NumberUtils.formatThousandSeparator(
                          NumberUtils.formatFixed(
                            (PositionTypeUtils.isCross(state.userEnterOrderParams?.positionType)
                                    ? state.userEnterOrderParams?.collateralCoin?.crossBalanceOfU
                                    : state.userEnterOrderParams?.collateralCoin?.balanceOfU)
                                .ifNullOrEmpty("--"),
                          ),
                          symbol: "\$",
                        ).toText(ColorName.white, 12.sp, fontWeight: FontWeight.w500),
                      ],
                    )
                  ],
                ),
                UiSizeBox.gapHorizontal(8.w),
                InkWell(
                  child: Assets.images_icons_ic_circle_add.svg(
                    width: 20.w,
                    height: 20.w,
                    fit: BoxFit.cover,
                  ),
                  onTap: () {
                    ProfileDepositScreenRoute(
                      coinCode: state.userEnterOrderParams?.collateralCoin?.coinCode ?? CoinCodeConstants.usdt,
                    ).push(context);
                  },
                ),
              ],
            );
          },
        ),
        UiSizeBox.gapVertical(12.w),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  _isTpSlChecked = !_isTpSlChecked;

                  context.read<TradeBloc>().add(TradeEvent.updateTakeProfit(""));
                  context.read<TradeBloc>().add(TradeEvent.updateStopLoss(""));
                });
              },
              child: SizedBox(
                width: 20.w,
                height: 20.w,
                child:
                    (_isTpSlChecked ? Assets.images_icons_ic_checkbox_check : Assets.images_icons_ic_checkbox_uncheck)
                        .svg(
                  width: 20.w,
                  height: 20.w,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            UiSizeBox.gapHorizontal(4.w),
            context.text.trade_basic_mode_tp_sl.toText(ColorName.white, 12.sp, fontWeight: FontWeight.w400),
          ],
        ),
        if (_isTpSlChecked) ...[
          UiSizeBox.gapVertical(12.w),
          Container(
            decoration: BoxDecoration(
              color: ColorName.ff242424,
              borderRadius: BorderRadius.all(Radius.circular(18.w)),
            ),
            height: 36.w,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            alignment: Alignment.center,
            child: BlocListener<TradeBloc, TradeState>(
              listener: (context, state) {
                takeProfitTextController.text = state.userEnterOrderParams?.takeProfit ?? "";
              },
              child: NumberTextFieldWidget(
                focusNode: _takeProfitFocusNode,
                precision: 6,
                controller: takeProfitTextController,
                hintText: context.text.trade_basic_mode_take_profit,
                onChanged: (value) {
                  context.read<TradeBloc>().add(TradeEvent.updateTakeProfit(value));
                },
                suffix: InkWell(
                  key: keyProfit,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      (TpSlTypeUtils.isPrice(state.userEnterOrderParams?.tpslType ?? TpSlType.price)
                              ? "${context.text.trade_basic_mode_price} (USDT)"
                              : "${context.text.trade_basic_mode_pnl} (USDT)")
                          .toText(Colors.white, 12.sp, fontWeight: FontWeight.w500),
                      Assets.images_icons_ic_trade_arrow_down.svg(width: 24.w, height: 24.w, fit: BoxFit.cover),
                    ],
                  ),
                  onTap: () async {
                    final newTpSlType = await PopupPricePnlSelector.show(
                      context,
                      keyProfit,
                      state.userEnterOrderParams?.tpslType ?? TpSlType.price,
                    );
                    if (newTpSlType != null && context.mounted) {
                      if (!mounted) return;
                      context.read<TradeBloc>().add(TradeEvent.updateTpSlType(newTpSlType));
                    }
                  },
                ),
              ),
            ),
          ),
          BlocBuilder<TradeBloc, TradeState>(
            builder: (context, state) {
              if (!TpSlTypeUtils.isPnl(state.userEnterOrderParams?.tpslType ?? TpSlType.price)) {
                return SizedBox.shrink();
              }

              return Column(
                children: [
                  UiSizeBox.gapVertical(8.w),
                  Row(
                    children: [
                      Expanded(
                          child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          context.text.trade_basic_mode_long_price
                              .toText(ColorName.main, 12.sp, fontWeight: FontWeight.w400),
                          PriceText(
                            state.uiNeedShowParams?.pairInfo?.pairId,
                            state.calculatedOrderParams?.openOrderParams?.tpslByPnl?.tpLong,
                            color: ColorName.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                            priceMode: PriceMode.price,
                          )
                        ],
                      )),
                      UiSizeBox.gapHorizontal(8.w),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            context.text.trade_basic_mode_short_price
                                .toText(ColorName.red, 12.sp, fontWeight: FontWeight.w400),
                            PriceText(
                              state.uiNeedShowParams?.pairInfo?.pairId,
                              state.calculatedOrderParams?.openOrderParams?.tpslByPnl?.tpShort,
                              color: ColorName.white,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                            )
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              );
            },
          ),
          UiSizeBox.gapVertical(12.w),
          Container(
            decoration: BoxDecoration(
              color: ColorName.ff242424,
              borderRadius: BorderRadius.all(Radius.circular(18.w)),
            ),
            height: 36.w,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            alignment: Alignment.center,
            child: BlocListener<TradeBloc, TradeState>(
              listener: (context, state) {
                stopLossTextController.text = state.userEnterOrderParams?.stopLoss ?? "";
              },
              child: NumberTextFieldWidget(
                focusNode: _stopLossFocusNode,
                precision: 6,
                controller: stopLossTextController,
                hintText: context.text.trade_basic_mode_stop_loss,
                inputType: TpSlTypeUtils.isPrice(state.userEnterOrderParams?.tpslType ?? TpSlType.price)
                    ? NumberInputType.positive
                    : NumberInputType.negative,
                onChanged: (value) {
                  context.read<TradeBloc>().add(TradeEvent.updateStopLoss(value));
                },
                suffix: InkWell(
                  key: keyLoss,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      (TpSlTypeUtils.isPrice(state.userEnterOrderParams?.tpslType ?? TpSlType.price)
                              ? "${context.text.trade_basic_mode_price} (USDT)"
                              : "${context.text.trade_basic_mode_pnl} (USDT)")
                          .toText(Colors.white, 12.sp, fontWeight: FontWeight.w500),
                      Assets.images_icons_ic_trade_arrow_down.svg(width: 24.w, height: 24.w, fit: BoxFit.cover),
                    ],
                  ),
                  onTap: () async {
                    final newTpSlType = await PopupPricePnlSelector.show(
                      context,
                      keyLoss,
                      state.userEnterOrderParams?.tpslType ?? TpSlType.price,
                    );
                    if (newTpSlType != null && context.mounted) {
                      if (!mounted) return;
                      context.read<TradeBloc>().add(TradeEvent.updateTpSlType(newTpSlType));
                    }
                  },
                ),
              ),
            ),
          ),
          BlocBuilder<TradeBloc, TradeState>(
            builder: (context, state) {
              if (TpSlTypeUtils.isPrice(state.userEnterOrderParams?.tpslType ?? TpSlType.price)) {
                return SizedBox.shrink();
              }

              return Column(
                children: [
                  UiSizeBox.gapVertical(8.w),
                  Row(
                    children: [
                      Expanded(
                          child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          context.text.trade_basic_mode_long_price
                              .toText(ColorName.main, 12.sp, fontWeight: FontWeight.w400),
                          PriceText(
                            state.uiNeedShowParams?.pairInfo?.pairId,
                            state.calculatedOrderParams?.openOrderParams?.tpslByPnl?.slLong,
                            color: ColorName.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          )
                        ],
                      )),
                      UiSizeBox.gapHorizontal(8.w),
                      Expanded(
                          child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          context.text.trade_basic_mode_short_price
                              .toText(ColorName.red, 10.sp, fontWeight: FontWeight.w400),
                          PriceText(
                            state.uiNeedShowParams?.pairInfo?.pairId,
                            state.calculatedOrderParams?.openOrderParams?.tpslByPnl?.slShort,
                            color: ColorName.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w400,
                          )
                        ],
                      ))
                    ],
                  )
                ],
              );
            },
          ),
        ],
        UiSizeBox.gapVertical(16.w),
        SizedBox(
          height: 36.w,
          child: state.uiNeedShowParams?.pairInfo?.pairConfig?.enableProfitShare == false &&
                  FeeModeUtils.isProfitShare(state.userEnterOrderParams?.feeMode)
              ? Container(
                  padding: EdgeInsets.symmetric(vertical: 2.w),
                  decoration: BoxDecoration(
                    color: ColorName.ff242424,
                    borderRadius: BorderRadius.circular(8.w),
                  ),
                  alignment: Alignment.center,
                  child: context.text.disable_profit_share_for_coin.toText(
                    ColorName.fff7931a,
                    12.sp,
                    fontWeight: FontWeight.w500,
                    maxLines: 2,
                    height: 1.3,
                  ),
                )
              : Row(
                  children: [
                    Expanded(
                      child: DebouncedElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorName.main,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                          textStyle: UiText.textStyle(ColorName.white, 14.sp, fontWeight: FontWeight.w600),
                        ),
                        onPressed: state.isExecuting
                            ? null
                            : () async {
                                if (context.read<AuthBloc>().state.isLoggedIn) {
                                  if (state.uiNeedShowParams?.isShowOrderConfirm == true) {
                                    OpenOrderConfirmBottomSheet.show(context, OrderWay.openLong);
                                  } else {
                                    context.read<TradeBloc>().add(TradeEvent.submitOpenOrder(OrderWay.openLong));
                                  }
                                } else {
                                  WelcomeScreenRoute(loginLocation: LoginLocation.inOther).push(context);
                                }
                              },
                        child: Text(context.text.trade_basic_mode_open_long),
                      ),
                    ),
                    UiSizeBox.gapHorizontal(8.w),
                    Expanded(
                      child: DebouncedElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorName.red,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                          textStyle: UiText.textStyle(ColorName.white, 14.sp, fontWeight: FontWeight.w600),
                        ),
                        onPressed: state.isExecuting
                            ? null
                            : () async {
                                if (context.read<AuthBloc>().state.isLoggedIn) {
                                  if (state.uiNeedShowParams?.isShowOrderConfirm == true) {
                                    OpenOrderConfirmBottomSheet.show(context, OrderWay.openShort);
                                  } else {
                                    context.read<TradeBloc>().add(TradeEvent.submitOpenOrder(OrderWay.openShort));
                                  }
                                } else {
                                  WelcomeScreenRoute(loginLocation: LoginLocation.inOther).push(context);
                                }
                              },
                        child: Text(context.text.trade_basic_mode_open_short),
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _uiCloseState(TradeState state) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: ColorName.ff242424,
            borderRadius: BorderRadius.all(Radius.circular(18.w)),
          ),
          height: 36.w,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          alignment: Alignment.center,
          child: BlocListener<TradeBloc, TradeState>(
            listener: (context, state) {
              closePositionTextController.text = NumberInputFormatter.formatValue(
                state.userEnterOrderParams?.closePositionSize ?? "",
                closePositionTextController,
                NumberInputType.positive,
              );
            },
            child: NumberTextFieldWidget(
              focusNode: _closePositionFocusNode,
              precision: 6,
              controller: closePositionTextController,
              hintText: context.text.trade_basic_mode_position_size,
              suffix: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    child: context.text.trade_basic_mode_max.toText(ColorName.main, 12.sp, fontWeight: FontWeight.w500),
                    onTap: () {
                      context.read<TradeBloc>().add(TradeEvent.setClosePositionSizeToMax());
                    },
                  ),
                  UiSizeBox.gapHorizontal(8.w),
                  "USDT".toText(ColorName.white, 12.sp, fontWeight: FontWeight.w500),
                ],
              ),
              onChanged: (value) {
                context.read<TradeBloc>().add(TradeEvent.updateClosePositionSize(value));
              },
            ),
          ),
        ),
        UiSizeBox.gapVertical(12.w),
        if (state.calculatedOrderParams?.closeOrderParams?.needShowClosePositionSeekBar == true &&
            state.calculatedOrderParams?.closeOrderParams?.canCloseMaxPositionSize != null) ...[
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: NumberSeekBarWidget(
              min: 0,
              max: (double.tryParse(state.calculatedOrderParams?.closeOrderParams?.canCloseMaxPositionSize ?? "0") ?? 1)
                  .toInt(),
              value: (double.tryParse(state.userEnterOrderParams?.closePositionSize ?? "0") ?? 0).toInt().toDouble(),
              onChange: (value) {
                context.read<TradeBloc>().add(TradeEvent.updateClosePositionSize(value.toString()));
              },
            ),
          ),
          UiSizeBox.gapVertical(12.w),
        ],
        Divider(color: ColorName.ff242424, height: 0.5.w),
        UiSizeBox.gapVertical(16.w),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  context.text.trade_basic_mode_available
                      .toText(context.colorScheme.onSecondary, 10.sp, fontWeight: FontWeight.w400),
                  PriceText(
                    state.uiNeedShowParams?.pairInfo?.pairId ?? "",
                    state.calculatedOrderParams?.closeOrderParams?.longPositionSize ?? "0",
                    color: ColorName.white,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    enableShowZero: false,
                    needDollarSymbol: true,
                  )
                ],
              ),
            ),
            UiSizeBox.gapHorizontal(8.w),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  context.text.trade_basic_mode_available
                      .toText(context.colorScheme.onSecondary, 10.sp, fontWeight: FontWeight.w400),
                  PriceText(
                    state.uiNeedShowParams?.pairInfo?.pairId ?? "",
                    state.calculatedOrderParams?.closeOrderParams?.shortPositionSize ?? "0",
                    color: ColorName.white,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    enableShowZero: false,
                    needDollarSymbol: true,
                  )
                ],
              ),
            ),
          ],
        ),
        UiSizeBox.gapVertical(16.w),
        SizedBox(
          height: 36.w,
          child: Row(
            children: [
              Expanded(
                child: DebouncedElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorName.red,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                    textStyle: UiText.textStyle(ColorName.white, 14.sp, fontWeight: FontWeight.w600),
                  ),
                  onPressed: state.isExecuting ||
                          state.calculatedOrderParams?.closeOrderParams?.currentSelectedLongPositionItem == null ||
                          NumberUtils.compareStringNumbers(
                                  state.userEnterOrderParams?.closePositionSize,
                                  state.calculatedOrderParams?.closeOrderParams?.currentSelectedLongPositionItem
                                      ?.holdSize) ==
                              CompareResult.greater
                      ? null
                      : () async {
                          if (context.read<AuthBloc>().state.isLoggedIn) {
                            if (state.uiNeedShowParams?.isShowOrderConfirm == true) {
                              final isNotShowAgain = await CloseOrderConfirmBottomSheet.show(
                                context: context,
                                positionId: state
                                        .calculatedOrderParams?.closeOrderParams?.currentSelectedLongPositionItem?.id ??
                                    "",
                                targetPositionSize: state.userEnterOrderParams?.closePositionSize ?? "",
                                orderType: OrderType.market,
                                orderWay: OrderWay.closeLong,
                              );
                              if (isNotShowAgain == true && context.mounted) {
                                context.read<TradeBloc>().add(TradeEvent.disableShowOrderConfirm());
                              }
                            } else {
                              context.read<TradeBloc>().add(TradeEvent.submitCloseOrder(OrderWay.closeLong));
                            }
                          } else {
                            WelcomeScreenRoute(loginLocation: LoginLocation.inOther).push(context);
                          }
                        },
                  child: Text(context.text.trade_basic_mode_close_long),
                ),
              ),
              UiSizeBox.gapHorizontal(8.w),
              Expanded(
                child: DebouncedElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorName.main,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.w)),
                    textStyle: UiText.textStyle(ColorName.white, 14.sp, fontWeight: FontWeight.w600),
                  ),
                  onPressed: state.isExecuting ||
                          state.calculatedOrderParams?.closeOrderParams?.currentSelectedShortPositionItem == null ||
                          NumberUtils.compareStringNumbers(
                                  state.userEnterOrderParams?.closePositionSize,
                                  state.calculatedOrderParams?.closeOrderParams?.currentSelectedShortPositionItem
                                      ?.holdSize) ==
                              CompareResult.greater
                      ? null
                      : () async {
                          if (context.read<AuthBloc>().state.isLoggedIn) {
                            if (state.uiNeedShowParams?.isShowOrderConfirm == true) {
                              final isNotShowAgain = await CloseOrderConfirmBottomSheet.show(
                                context: context,
                                positionId: state.calculatedOrderParams?.closeOrderParams
                                        ?.currentSelectedShortPositionItem?.id ??
                                    "",
                                targetPositionSize: state.userEnterOrderParams?.closePositionSize ?? "",
                                orderType: OrderType.market,
                                orderWay: OrderWay.closeShort,
                              );
                              if (isNotShowAgain == true && context.mounted) {
                                context.read<TradeBloc>().add(TradeEvent.disableShowOrderConfirm());
                              }
                            } else {
                              context.read<TradeBloc>().add(TradeEvent.submitCloseOrder(OrderWay.closeShort));
                            }
                          } else {
                            WelcomeScreenRoute(loginLocation: LoginLocation.inOther).push(context);
                          }
                        },
                  child: Text(context.text.trade_basic_mode_close_short),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }

  int _getOpenOrderSeekBarMinValue(TradeState state) {
    if (OpenOrderTypeUtils.isCollateral(state.userEnterOrderParams?.openOrderType)) {
      final availableBalanceOfU = state.userEnterOrderParams?.collateralCoin?.balanceOfU.ifNullOrEmpty("0") ?? "0";
      return (double.tryParse(NumberUtils.multiply(availableBalanceOfU, "0.01")) ?? 0).toInt();
    } else if (OpenOrderTypeUtils.isPositionSize(state.userEnterOrderParams?.openOrderType)) {
      final availablePositionSize = NumberUtils.multiply(
        state.userEnterOrderParams?.collateralCoin?.balanceOfU.ifNullOrEmpty("0") ?? "0",
        state.userEnterOrderParams?.leverage ?? TradeConfigConstants.defaultLeverage,
      );
      return (double.tryParse(NumberUtils.multiply(availablePositionSize, "0.01")) ?? 0).toInt();
    }

    return 0;
  }

  int _getOpenOrderSeekBarMaxValue(TradeState state) {
    if (OpenOrderTypeUtils.isCollateral(state.userEnterOrderParams?.openOrderType)) {
      return (double.tryParse(state.userEnterOrderParams?.collateralCoin?.balanceOfU.ifNullOrEmpty("0") ?? "0") ?? 0)
          .toInt();
    } else if (OpenOrderTypeUtils.isPositionSize(state.userEnterOrderParams?.openOrderType)) {
      return (double.tryParse(
                NumberUtils.multiply(
                  state.userEnterOrderParams?.collateralCoin?.balanceOfU.ifNullOrEmpty("0") ?? "0",
                  state.userEnterOrderParams?.leverage ?? TradeConfigConstants.defaultLeverage,
                ),
              ) ??
              1)
          .toInt();
    }

    return 0;
  }
}
