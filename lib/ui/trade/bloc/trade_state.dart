import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/utils/fee_mode_utils.dart';
import 'package:ignix/core/utils/open_order_type_utils.dart';
import 'package:ignix/core/utils/order_type_utils.dart';
import 'package:ignix/core/utils/position_mode_utils.dart';
import 'package:ignix/core/utils/position_type_utils.dart';
import 'package:ignix/core/utils/tpsl_type_utils.dart';
import 'package:ignix/domain/market/entities/k_line_item.dart';
import 'package:ignix/domain/pool/entities/pair_config.dart';
import 'package:ignix/domain/user/entities/position_item.dart';
import 'package:ignix/ui/common/bloc/toast/message.dart';
import 'package:ignix/ui/trade/widget/k_line/types/candlestick_style_type.dart';
import 'package:ignix/ui/trade/widget/k_line/types/indicator_type.dart';
import 'package:ignix/ui/trade/widget/k_line/types/sub_chart_type.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trade_state.freezed.dart';

@freezed
abstract class TradeState with _$TradeState {
  const factory TradeState({
    UiNeedShowParams? uiNeedShowParams,
    UserEnterOrderParams? userEnterOrderParams,
    CalculatedOrderParams? calculatedOrderParams,
    Message? message,
    @Default(false) bool isExecuting,
  }) = _TradeState;
}

@freezed
abstract class UiNeedShowParams with _$UiNeedShowParams {
  const factory UiNeedShowParams({
    TradePairInfo? pairInfo,
    CollateralInfo? collateralInfo,
    List<KLineItem>? kLineData,
    String? kLineGranularity,
    IndicatorType? kLineMainIndicator,
    SubChartType? kLineSubIndicator,
    CandlestickStyleType? kLineCandlestickStyle,
    bool? isShowOrderConfirm,
    bool? isUseAutoSwitchToMaxLeverage,
    bool? isEnableMaxLeverageChangeAlert,
  }) = _UiNeedShowParams;
}

@freezed
abstract class TradePairInfo with _$TradePairInfo {
  const factory TradePairInfo({
    String? pairId,
    bool? isFav,
    String? baseToken,
    String? quoteToken,
    String? baseTokenLogo,
    int? priceDecimal,
    TradePairPrice? tradePairPrice,
    PairConfig? pairConfig,
    String? limitOrderPriceForUi,
  }) = _TradePairInfo;
}

@freezed
abstract class TradePairPrice with _$TradePairPrice {
  const factory TradePairPrice({
    String? pairId,
    String? price,
    String? volume24,
    String? changePercentage,
    String? fundingFeeRate,
  }) = _TradePairPrice;
}

@freezed
abstract class CollateralInfo with _$CollateralInfo {
  const factory CollateralInfo({
    List<TradeCollateralListItem>? collateralList,
    CrossMarginReview? crossMarginReview,
    String? collateralAmount,
    String? flatFee,
    String? slippageFee,
  }) = _CollateralInfo;
}

@freezed
abstract class TradeCollateralListItem with _$TradeCollateralListItem {
  const factory TradeCollateralListItem({
    String? coinCode,
    String? tokenLogo,
    String? tokenName,
    String? tokenFullName,
    String? balance,
    String? balanceOfU,
    String? crossBalance,
    String? crossBalanceOfU,
    int? poolId,
    int? decimal,
    String? hairCut,
    String? balanceFreezeForCross,
    String? balanceFreezeForIsolated,
    String? price,
  }) = _TradeCollateralListItem;
}

/// 用户手动选择或输入的内容
@freezed
abstract class UserEnterOrderParams with _$UserEnterOrderParams {
  const factory UserEnterOrderParams({
    String? leverage,
    PositionMode? positionMode,
    PositionType? positionType,
    FeeMode? feeMode,
    TradeCollateralListItem? collateralCoin,
    OrderType? orderType,
    OpenOrderType? openOrderType,
    String? limitOrderPrice,
    String? collateralAmountOfU,
    TpSlType? tpslType,
    String? takeProfit,
    String? stopLoss,
    String? closePositionSize,
  }) = _UserEnterOrderParams;
}

/// 根据用户手动选择或输入的内容进行计算后的结果
@freezed
abstract class CalculatedOrderParams with _$CalculatedOrderParams {
  const factory CalculatedOrderParams({
    CalculatedOpenOrderParams? openOrderParams,
    CalculatedCloseOrderParams? closeOrderParams,
  }) = _CalculatedOrderParams;
}

@freezed
abstract class CalculatedCloseOrderParams with _$CalculatedCloseOrderParams {
  const factory CalculatedCloseOrderParams({
    String? longPositionSize, // 多仓位大小
    String? shortPositionSize, // 空仓位大小
    bool? hasLongPosition,
    bool? hasShortPosition,
    bool? needShowClosePositionSeekBar,
    String? canCloseMaxPositionSize,
    PositionItem? currentSelectedShortPositionItem,
    PositionItem? currentSelectedLongPositionItem,
  }) = _CalculatedCloseOrderParams;
}

@freezed
abstract class CalculatedOpenOrderParams with _$CalculatedOpenOrderParams {
  const factory CalculatedOpenOrderParams({
    String? positionSize, // 仓位大小
    String? liqPrice, // 强平价格
    TpslByPrice? tpslByPrice, // 用 Price 模式计算止盈金额和止损金额
    TpslByPnl? tpslByPnl, // 用 PNL 模式计算止盈价格和止损价格
  }) = _CalculatedOpenOrderParams;
}

@freezed
abstract class TpslByPrice with _$TpslByPrice {
  const factory TpslByPrice({
    String? tpShort,
    String? tpLong,
    String? slShort,
    String? slLong,
  }) = _TpslByPrice;
}

@freezed
abstract class TpslByPnl with _$TpslByPnl {
  const factory TpslByPnl({
    String? tpShort,
    String? tpLong,
    String? slShort,
    String? slLong,
  }) = _TpslByPnl;
}

@freezed
abstract class CrossMarginReview with _$CrossMarginReview {
  const factory CrossMarginReview({
    String? marginEquity,
    String? marginUpnl,
    String? marginLeverage,
    String? marginHealth,
    String? marginAvailable,
  }) = _CrossMarginReview;
}

enum TradeMessageType implements BaseMessageType {
  failureCollateralNeedEnter,
  failureLeverageNeedEnter,
  failureInsufficientBalance,
  failureLimitOrderNeedEnterPrice,
  failureSubmitOpenOrder,
  successSubmitOpenOrder,
  failureNoPositionForClose,
  failureSubmitCloseOrder,
  successSubmitCloseOrder,
  failureFeeModeNoSwitch,
  failurePositionModeNoSwitch,
  failureFetchData,
  failurePositionModeNoSwitchWithCrossPositionType,
  failurePositionTypeNoSwitchWithAtomicPositionMode,
  toastTradeFill,
  noUseAutoSwitchToNewMaxLeverageWhenMaxLeverageChange,
  useAutoSwitchToNewMaxLeverageWhenMaxLeverageChange,
  failureOpenOrderTpslLimit;

  @override
  String getMessageFromType(BuildContext context, {List<dynamic>? extra}) {
    switch (this) {
      case TradeMessageType.failureFetchData:
        throw UnimplementedError();
      case TradeMessageType.failureCollateralNeedEnter:
        return context.text.trade_failure_collateral_need_enter;
      case TradeMessageType.failureLeverageNeedEnter:
        return context.text.trade_failure_leverage_need_enter;
      case TradeMessageType.failureInsufficientBalance:
        return context.text.trade_failure_insufficient_balance;
      case TradeMessageType.failureLimitOrderNeedEnterPrice:
        return context.text.trade_failure_limit_order_need_enter_price;
      case TradeMessageType.failureSubmitOpenOrder:
        return extra?[0] as String;
      case TradeMessageType.successSubmitOpenOrder:
        return context.text.trade_success_submit_open_order;
      case TradeMessageType.failureNoPositionForClose:
        return context.text.trade_failure_no_position_for_close;
      case TradeMessageType.failureSubmitCloseOrder:
        return extra?[0] as String;
      case TradeMessageType.successSubmitCloseOrder:
        return context.text.trade_success_submit_close_order;
      case TradeMessageType.failureFeeModeNoSwitch:
        return context.text.trade_failure_fee_mode_no_switch(extra?[0] as String);
      case TradeMessageType.failurePositionModeNoSwitch:
        return context.text.trade_failure_position_mode_no_switch(extra?[0] as String);
      case TradeMessageType.failurePositionModeNoSwitchWithCrossPositionType:
        return context.text.trade_failure_position_mode_no_switch_with_cross_position_type;
      case TradeMessageType.failurePositionTypeNoSwitchWithAtomicPositionMode:
        return context.text.trade_failure_position_type_no_switch_with_atomic_position_mode;
      case TradeMessageType.toastTradeFill:
        final donePnl = extra?[0] as String;
        final currency = extra?[1] as String;
        final feeSavedUsd = extra?[2] as String;
        return context.text.trade_success_update_trade_fill(donePnl, currency, feeSavedUsd);
      case TradeMessageType.noUseAutoSwitchToNewMaxLeverageWhenMaxLeverageChange:
        final symbol = extra?[0] as String;
        final oldMaxLeverage = extra?[1] as String;
        final newMaxLeverage = extra?[2] as String;
        return context.text.trade_no_use_auto_switch_to_new_max_leverage_when_max_leverage_change(
            symbol, oldMaxLeverage, newMaxLeverage);
      case TradeMessageType.useAutoSwitchToNewMaxLeverageWhenMaxLeverageChange:
        final symbol = extra?[0] as String;
        final oldMaxLeverage = extra?[1] as String;
        final newMaxLeverage = extra?[2] as String;
        return context.text
            .trade_use_auto_switch_to_new_max_leverage_when_max_leverage_change(symbol, oldMaxLeverage, newMaxLeverage);
      case TradeMessageType.failureOpenOrderTpslLimit:
        return extra?[0] as String;
    }
  }
}
