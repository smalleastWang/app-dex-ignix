// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trade_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TradeEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is TradeEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TradeEvent()';
  }
}

/// @nodoc
class $TradeEventCopyWith<$Res> {
  $TradeEventCopyWith(TradeEvent _, $Res Function(TradeEvent) __);
}

/// Adds pattern-matching-related methods to [TradeEvent].
extension TradeEventPatterns on TradeEvent {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(Initialize value)? initialize,
    TResult Function(UpdateTicker value)? updateTicker,
    TResult Function(UpdatePositions value)? updatePositions,
    TResult Function(UpdateUserAssets value)? updateUserAssets,
    TResult Function(UpdateLeverage value)? updateLeverage,
    TResult Function(UpdatePositionMode value)? updatePositionMode,
    TResult Function(UpdateCollateralCoin value)? updateCollateralCoin,
    TResult Function(UpdateOrderType value)? updateOrderType,
    TResult Function(UpdateOpenOrderType value)? updateOpenOrderType,
    TResult Function(UpdateLimitOrderPrice value)? updateLimitOrderPrice,
    TResult Function(UpdateCollateralAmountOfU value)?
        updateCollateralAmountOfU,
    TResult Function(UpdateTpSlType value)? updateTpSlType,
    TResult Function(UpdateTakeProfit value)? updateTakeProfit,
    TResult Function(UpdateStopLoss value)? updateStopLoss,
    TResult Function(UpdatePositionType value)? updatePositionType,
    TResult Function(UpdateFeeMode value)? updateFeeMode,
    TResult Function(UpdateClosePositionSize value)? updateClosePositionSize,
    TResult Function(SetClosePositionSizeToMax value)?
        setClosePositionSizeToMax,
    TResult Function(SubmitOpenOrder value)? submitOpenOrder,
    TResult Function(SubmitCloseOrder value)? submitCloseOrder,
    TResult Function(ChangeFavState value)? changeFavState,
    TResult Function(UpdateCrossEquity value)? updateCrossEquity,
    TResult Function(UpdateKLineGranularity value)? updateKLineGranularity,
    TResult Function(UpdateKLineMainIndicator value)? updateKLineMainIndicator,
    TResult Function(UpdateKLineSubIndicator value)? updateKLineSubIndicator,
    TResult Function(UpdateKLineCandlestickStyle value)?
        updateKLineCandlestickStyle,
    TResult Function(ToggleShowOrderConfirm value)? toggleShowOrderConfirm,
    TResult Function(DisableShowOrderConfirm value)? disableShowOrderConfirm,
    TResult Function(UpdateTradeFill value)? updateTradeFill,
    TResult Function(UpdateNewMaxLeverage value)? updateNewMaxLeverage,
    TResult Function(ToggleUseAutoSwitchToMaxLeverage value)?
        toggleUseAutoSwitchToMaxLeverage,
    TResult Function(UpdateCollateral value)? updateCollateral,
    TResult Function(ToggleMaxLeverageChangeAlert value)?
        toggleMaxLeverageChangeAlert,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case UpdateTicker() when updateTicker != null:
        return updateTicker(_that);
      case UpdatePositions() when updatePositions != null:
        return updatePositions(_that);
      case UpdateUserAssets() when updateUserAssets != null:
        return updateUserAssets(_that);
      case UpdateLeverage() when updateLeverage != null:
        return updateLeverage(_that);
      case UpdatePositionMode() when updatePositionMode != null:
        return updatePositionMode(_that);
      case UpdateCollateralCoin() when updateCollateralCoin != null:
        return updateCollateralCoin(_that);
      case UpdateOrderType() when updateOrderType != null:
        return updateOrderType(_that);
      case UpdateOpenOrderType() when updateOpenOrderType != null:
        return updateOpenOrderType(_that);
      case UpdateLimitOrderPrice() when updateLimitOrderPrice != null:
        return updateLimitOrderPrice(_that);
      case UpdateCollateralAmountOfU() when updateCollateralAmountOfU != null:
        return updateCollateralAmountOfU(_that);
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that);
      case UpdatePositionType() when updatePositionType != null:
        return updatePositionType(_that);
      case UpdateFeeMode() when updateFeeMode != null:
        return updateFeeMode(_that);
      case UpdateClosePositionSize() when updateClosePositionSize != null:
        return updateClosePositionSize(_that);
      case SetClosePositionSizeToMax() when setClosePositionSizeToMax != null:
        return setClosePositionSizeToMax(_that);
      case SubmitOpenOrder() when submitOpenOrder != null:
        return submitOpenOrder(_that);
      case SubmitCloseOrder() when submitCloseOrder != null:
        return submitCloseOrder(_that);
      case ChangeFavState() when changeFavState != null:
        return changeFavState(_that);
      case UpdateCrossEquity() when updateCrossEquity != null:
        return updateCrossEquity(_that);
      case UpdateKLineGranularity() when updateKLineGranularity != null:
        return updateKLineGranularity(_that);
      case UpdateKLineMainIndicator() when updateKLineMainIndicator != null:
        return updateKLineMainIndicator(_that);
      case UpdateKLineSubIndicator() when updateKLineSubIndicator != null:
        return updateKLineSubIndicator(_that);
      case UpdateKLineCandlestickStyle()
          when updateKLineCandlestickStyle != null:
        return updateKLineCandlestickStyle(_that);
      case ToggleShowOrderConfirm() when toggleShowOrderConfirm != null:
        return toggleShowOrderConfirm(_that);
      case DisableShowOrderConfirm() when disableShowOrderConfirm != null:
        return disableShowOrderConfirm(_that);
      case UpdateTradeFill() when updateTradeFill != null:
        return updateTradeFill(_that);
      case UpdateNewMaxLeverage() when updateNewMaxLeverage != null:
        return updateNewMaxLeverage(_that);
      case ToggleUseAutoSwitchToMaxLeverage()
          when toggleUseAutoSwitchToMaxLeverage != null:
        return toggleUseAutoSwitchToMaxLeverage(_that);
      case UpdateCollateral() when updateCollateral != null:
        return updateCollateral(_that);
      case ToggleMaxLeverageChangeAlert()
          when toggleMaxLeverageChangeAlert != null:
        return toggleMaxLeverageChangeAlert(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(Initialize value) initialize,
    required TResult Function(UpdateTicker value) updateTicker,
    required TResult Function(UpdatePositions value) updatePositions,
    required TResult Function(UpdateUserAssets value) updateUserAssets,
    required TResult Function(UpdateLeverage value) updateLeverage,
    required TResult Function(UpdatePositionMode value) updatePositionMode,
    required TResult Function(UpdateCollateralCoin value) updateCollateralCoin,
    required TResult Function(UpdateOrderType value) updateOrderType,
    required TResult Function(UpdateOpenOrderType value) updateOpenOrderType,
    required TResult Function(UpdateLimitOrderPrice value)
        updateLimitOrderPrice,
    required TResult Function(UpdateCollateralAmountOfU value)
        updateCollateralAmountOfU,
    required TResult Function(UpdateTpSlType value) updateTpSlType,
    required TResult Function(UpdateTakeProfit value) updateTakeProfit,
    required TResult Function(UpdateStopLoss value) updateStopLoss,
    required TResult Function(UpdatePositionType value) updatePositionType,
    required TResult Function(UpdateFeeMode value) updateFeeMode,
    required TResult Function(UpdateClosePositionSize value)
        updateClosePositionSize,
    required TResult Function(SetClosePositionSizeToMax value)
        setClosePositionSizeToMax,
    required TResult Function(SubmitOpenOrder value) submitOpenOrder,
    required TResult Function(SubmitCloseOrder value) submitCloseOrder,
    required TResult Function(ChangeFavState value) changeFavState,
    required TResult Function(UpdateCrossEquity value) updateCrossEquity,
    required TResult Function(UpdateKLineGranularity value)
        updateKLineGranularity,
    required TResult Function(UpdateKLineMainIndicator value)
        updateKLineMainIndicator,
    required TResult Function(UpdateKLineSubIndicator value)
        updateKLineSubIndicator,
    required TResult Function(UpdateKLineCandlestickStyle value)
        updateKLineCandlestickStyle,
    required TResult Function(ToggleShowOrderConfirm value)
        toggleShowOrderConfirm,
    required TResult Function(DisableShowOrderConfirm value)
        disableShowOrderConfirm,
    required TResult Function(UpdateTradeFill value) updateTradeFill,
    required TResult Function(UpdateNewMaxLeverage value) updateNewMaxLeverage,
    required TResult Function(ToggleUseAutoSwitchToMaxLeverage value)
        toggleUseAutoSwitchToMaxLeverage,
    required TResult Function(UpdateCollateral value) updateCollateral,
    required TResult Function(ToggleMaxLeverageChangeAlert value)
        toggleMaxLeverageChangeAlert,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that);
      case UpdateTicker():
        return updateTicker(_that);
      case UpdatePositions():
        return updatePositions(_that);
      case UpdateUserAssets():
        return updateUserAssets(_that);
      case UpdateLeverage():
        return updateLeverage(_that);
      case UpdatePositionMode():
        return updatePositionMode(_that);
      case UpdateCollateralCoin():
        return updateCollateralCoin(_that);
      case UpdateOrderType():
        return updateOrderType(_that);
      case UpdateOpenOrderType():
        return updateOpenOrderType(_that);
      case UpdateLimitOrderPrice():
        return updateLimitOrderPrice(_that);
      case UpdateCollateralAmountOfU():
        return updateCollateralAmountOfU(_that);
      case UpdateTpSlType():
        return updateTpSlType(_that);
      case UpdateTakeProfit():
        return updateTakeProfit(_that);
      case UpdateStopLoss():
        return updateStopLoss(_that);
      case UpdatePositionType():
        return updatePositionType(_that);
      case UpdateFeeMode():
        return updateFeeMode(_that);
      case UpdateClosePositionSize():
        return updateClosePositionSize(_that);
      case SetClosePositionSizeToMax():
        return setClosePositionSizeToMax(_that);
      case SubmitOpenOrder():
        return submitOpenOrder(_that);
      case SubmitCloseOrder():
        return submitCloseOrder(_that);
      case ChangeFavState():
        return changeFavState(_that);
      case UpdateCrossEquity():
        return updateCrossEquity(_that);
      case UpdateKLineGranularity():
        return updateKLineGranularity(_that);
      case UpdateKLineMainIndicator():
        return updateKLineMainIndicator(_that);
      case UpdateKLineSubIndicator():
        return updateKLineSubIndicator(_that);
      case UpdateKLineCandlestickStyle():
        return updateKLineCandlestickStyle(_that);
      case ToggleShowOrderConfirm():
        return toggleShowOrderConfirm(_that);
      case DisableShowOrderConfirm():
        return disableShowOrderConfirm(_that);
      case UpdateTradeFill():
        return updateTradeFill(_that);
      case UpdateNewMaxLeverage():
        return updateNewMaxLeverage(_that);
      case ToggleUseAutoSwitchToMaxLeverage():
        return toggleUseAutoSwitchToMaxLeverage(_that);
      case UpdateCollateral():
        return updateCollateral(_that);
      case ToggleMaxLeverageChangeAlert():
        return toggleMaxLeverageChangeAlert(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(Initialize value)? initialize,
    TResult? Function(UpdateTicker value)? updateTicker,
    TResult? Function(UpdatePositions value)? updatePositions,
    TResult? Function(UpdateUserAssets value)? updateUserAssets,
    TResult? Function(UpdateLeverage value)? updateLeverage,
    TResult? Function(UpdatePositionMode value)? updatePositionMode,
    TResult? Function(UpdateCollateralCoin value)? updateCollateralCoin,
    TResult? Function(UpdateOrderType value)? updateOrderType,
    TResult? Function(UpdateOpenOrderType value)? updateOpenOrderType,
    TResult? Function(UpdateLimitOrderPrice value)? updateLimitOrderPrice,
    TResult? Function(UpdateCollateralAmountOfU value)?
        updateCollateralAmountOfU,
    TResult? Function(UpdateTpSlType value)? updateTpSlType,
    TResult? Function(UpdateTakeProfit value)? updateTakeProfit,
    TResult? Function(UpdateStopLoss value)? updateStopLoss,
    TResult? Function(UpdatePositionType value)? updatePositionType,
    TResult? Function(UpdateFeeMode value)? updateFeeMode,
    TResult? Function(UpdateClosePositionSize value)? updateClosePositionSize,
    TResult? Function(SetClosePositionSizeToMax value)?
        setClosePositionSizeToMax,
    TResult? Function(SubmitOpenOrder value)? submitOpenOrder,
    TResult? Function(SubmitCloseOrder value)? submitCloseOrder,
    TResult? Function(ChangeFavState value)? changeFavState,
    TResult? Function(UpdateCrossEquity value)? updateCrossEquity,
    TResult? Function(UpdateKLineGranularity value)? updateKLineGranularity,
    TResult? Function(UpdateKLineMainIndicator value)? updateKLineMainIndicator,
    TResult? Function(UpdateKLineSubIndicator value)? updateKLineSubIndicator,
    TResult? Function(UpdateKLineCandlestickStyle value)?
        updateKLineCandlestickStyle,
    TResult? Function(ToggleShowOrderConfirm value)? toggleShowOrderConfirm,
    TResult? Function(DisableShowOrderConfirm value)? disableShowOrderConfirm,
    TResult? Function(UpdateTradeFill value)? updateTradeFill,
    TResult? Function(UpdateNewMaxLeverage value)? updateNewMaxLeverage,
    TResult? Function(ToggleUseAutoSwitchToMaxLeverage value)?
        toggleUseAutoSwitchToMaxLeverage,
    TResult? Function(UpdateCollateral value)? updateCollateral,
    TResult? Function(ToggleMaxLeverageChangeAlert value)?
        toggleMaxLeverageChangeAlert,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case UpdateTicker() when updateTicker != null:
        return updateTicker(_that);
      case UpdatePositions() when updatePositions != null:
        return updatePositions(_that);
      case UpdateUserAssets() when updateUserAssets != null:
        return updateUserAssets(_that);
      case UpdateLeverage() when updateLeverage != null:
        return updateLeverage(_that);
      case UpdatePositionMode() when updatePositionMode != null:
        return updatePositionMode(_that);
      case UpdateCollateralCoin() when updateCollateralCoin != null:
        return updateCollateralCoin(_that);
      case UpdateOrderType() when updateOrderType != null:
        return updateOrderType(_that);
      case UpdateOpenOrderType() when updateOpenOrderType != null:
        return updateOpenOrderType(_that);
      case UpdateLimitOrderPrice() when updateLimitOrderPrice != null:
        return updateLimitOrderPrice(_that);
      case UpdateCollateralAmountOfU() when updateCollateralAmountOfU != null:
        return updateCollateralAmountOfU(_that);
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that);
      case UpdatePositionType() when updatePositionType != null:
        return updatePositionType(_that);
      case UpdateFeeMode() when updateFeeMode != null:
        return updateFeeMode(_that);
      case UpdateClosePositionSize() when updateClosePositionSize != null:
        return updateClosePositionSize(_that);
      case SetClosePositionSizeToMax() when setClosePositionSizeToMax != null:
        return setClosePositionSizeToMax(_that);
      case SubmitOpenOrder() when submitOpenOrder != null:
        return submitOpenOrder(_that);
      case SubmitCloseOrder() when submitCloseOrder != null:
        return submitCloseOrder(_that);
      case ChangeFavState() when changeFavState != null:
        return changeFavState(_that);
      case UpdateCrossEquity() when updateCrossEquity != null:
        return updateCrossEquity(_that);
      case UpdateKLineGranularity() when updateKLineGranularity != null:
        return updateKLineGranularity(_that);
      case UpdateKLineMainIndicator() when updateKLineMainIndicator != null:
        return updateKLineMainIndicator(_that);
      case UpdateKLineSubIndicator() when updateKLineSubIndicator != null:
        return updateKLineSubIndicator(_that);
      case UpdateKLineCandlestickStyle()
          when updateKLineCandlestickStyle != null:
        return updateKLineCandlestickStyle(_that);
      case ToggleShowOrderConfirm() when toggleShowOrderConfirm != null:
        return toggleShowOrderConfirm(_that);
      case DisableShowOrderConfirm() when disableShowOrderConfirm != null:
        return disableShowOrderConfirm(_that);
      case UpdateTradeFill() when updateTradeFill != null:
        return updateTradeFill(_that);
      case UpdateNewMaxLeverage() when updateNewMaxLeverage != null:
        return updateNewMaxLeverage(_that);
      case ToggleUseAutoSwitchToMaxLeverage()
          when toggleUseAutoSwitchToMaxLeverage != null:
        return toggleUseAutoSwitchToMaxLeverage(_that);
      case UpdateCollateral() when updateCollateral != null:
        return updateCollateral(_that);
      case ToggleMaxLeverageChangeAlert()
          when toggleMaxLeverageChangeAlert != null:
        return toggleMaxLeverageChangeAlert(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String? pairId)? initialize,
    TResult Function(String pairId, SingleTicker singleTicker)? updateTicker,
    TResult Function(List<PositionItem> newPositions)? updatePositions,
    TResult Function(UserAssets userAssets)? updateUserAssets,
    TResult Function(String leverage)? updateLeverage,
    TResult Function(PositionMode positionMode)? updatePositionMode,
    TResult Function(TradeCollateralListItem collateral)? updateCollateralCoin,
    TResult Function(OrderType orderType)? updateOrderType,
    TResult Function(OpenOrderType openOrderType)? updateOpenOrderType,
    TResult Function(String limitOrderPrice)? updateLimitOrderPrice,
    TResult Function(String collateralAmountOfU)? updateCollateralAmountOfU,
    TResult Function(TpSlType tpslType)? updateTpSlType,
    TResult Function(String takeProfit)? updateTakeProfit,
    TResult Function(String stopLoss)? updateStopLoss,
    TResult Function(PositionType positionType)? updatePositionType,
    TResult Function(FeeMode feeMode)? updateFeeMode,
    TResult Function(String closePositionSize)? updateClosePositionSize,
    TResult Function()? setClosePositionSizeToMax,
    TResult Function(OrderWay orderWay)? submitOpenOrder,
    TResult Function(OrderWay orderWay)? submitCloseOrder,
    TResult Function()? changeFavState,
    TResult Function(Map<String, CrossEquityItem> crossEquity)?
        updateCrossEquity,
    TResult Function(String value)? updateKLineGranularity,
    TResult Function(IndicatorType? value)? updateKLineMainIndicator,
    TResult Function(SubChartType? value)? updateKLineSubIndicator,
    TResult Function(CandlestickStyleType? value)? updateKLineCandlestickStyle,
    TResult Function()? toggleShowOrderConfirm,
    TResult Function()? disableShowOrderConfirm,
    TResult Function(TradeFillItem tradeFill)? updateTradeFill,
    TResult Function(int currentMaxLeverage, int newMaxLeverage)?
        updateNewMaxLeverage,
    TResult Function()? toggleUseAutoSwitchToMaxLeverage,
    TResult Function(String pairId)? updateCollateral,
    TResult Function()? toggleMaxLeverageChangeAlert,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.pairId);
      case UpdateTicker() when updateTicker != null:
        return updateTicker(_that.pairId, _that.singleTicker);
      case UpdatePositions() when updatePositions != null:
        return updatePositions(_that.newPositions);
      case UpdateUserAssets() when updateUserAssets != null:
        return updateUserAssets(_that.userAssets);
      case UpdateLeverage() when updateLeverage != null:
        return updateLeverage(_that.leverage);
      case UpdatePositionMode() when updatePositionMode != null:
        return updatePositionMode(_that.positionMode);
      case UpdateCollateralCoin() when updateCollateralCoin != null:
        return updateCollateralCoin(_that.collateral);
      case UpdateOrderType() when updateOrderType != null:
        return updateOrderType(_that.orderType);
      case UpdateOpenOrderType() when updateOpenOrderType != null:
        return updateOpenOrderType(_that.openOrderType);
      case UpdateLimitOrderPrice() when updateLimitOrderPrice != null:
        return updateLimitOrderPrice(_that.limitOrderPrice);
      case UpdateCollateralAmountOfU() when updateCollateralAmountOfU != null:
        return updateCollateralAmountOfU(_that.collateralAmountOfU);
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that.tpslType);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that.takeProfit);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that.stopLoss);
      case UpdatePositionType() when updatePositionType != null:
        return updatePositionType(_that.positionType);
      case UpdateFeeMode() when updateFeeMode != null:
        return updateFeeMode(_that.feeMode);
      case UpdateClosePositionSize() when updateClosePositionSize != null:
        return updateClosePositionSize(_that.closePositionSize);
      case SetClosePositionSizeToMax() when setClosePositionSizeToMax != null:
        return setClosePositionSizeToMax();
      case SubmitOpenOrder() when submitOpenOrder != null:
        return submitOpenOrder(_that.orderWay);
      case SubmitCloseOrder() when submitCloseOrder != null:
        return submitCloseOrder(_that.orderWay);
      case ChangeFavState() when changeFavState != null:
        return changeFavState();
      case UpdateCrossEquity() when updateCrossEquity != null:
        return updateCrossEquity(_that.crossEquity);
      case UpdateKLineGranularity() when updateKLineGranularity != null:
        return updateKLineGranularity(_that.value);
      case UpdateKLineMainIndicator() when updateKLineMainIndicator != null:
        return updateKLineMainIndicator(_that.value);
      case UpdateKLineSubIndicator() when updateKLineSubIndicator != null:
        return updateKLineSubIndicator(_that.value);
      case UpdateKLineCandlestickStyle()
          when updateKLineCandlestickStyle != null:
        return updateKLineCandlestickStyle(_that.value);
      case ToggleShowOrderConfirm() when toggleShowOrderConfirm != null:
        return toggleShowOrderConfirm();
      case DisableShowOrderConfirm() when disableShowOrderConfirm != null:
        return disableShowOrderConfirm();
      case UpdateTradeFill() when updateTradeFill != null:
        return updateTradeFill(_that.tradeFill);
      case UpdateNewMaxLeverage() when updateNewMaxLeverage != null:
        return updateNewMaxLeverage(
            _that.currentMaxLeverage, _that.newMaxLeverage);
      case ToggleUseAutoSwitchToMaxLeverage()
          when toggleUseAutoSwitchToMaxLeverage != null:
        return toggleUseAutoSwitchToMaxLeverage();
      case UpdateCollateral() when updateCollateral != null:
        return updateCollateral(_that.pairId);
      case ToggleMaxLeverageChangeAlert()
          when toggleMaxLeverageChangeAlert != null:
        return toggleMaxLeverageChangeAlert();
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String? pairId) initialize,
    required TResult Function(String pairId, SingleTicker singleTicker)
        updateTicker,
    required TResult Function(List<PositionItem> newPositions) updatePositions,
    required TResult Function(UserAssets userAssets) updateUserAssets,
    required TResult Function(String leverage) updateLeverage,
    required TResult Function(PositionMode positionMode) updatePositionMode,
    required TResult Function(TradeCollateralListItem collateral)
        updateCollateralCoin,
    required TResult Function(OrderType orderType) updateOrderType,
    required TResult Function(OpenOrderType openOrderType) updateOpenOrderType,
    required TResult Function(String limitOrderPrice) updateLimitOrderPrice,
    required TResult Function(String collateralAmountOfU)
        updateCollateralAmountOfU,
    required TResult Function(TpSlType tpslType) updateTpSlType,
    required TResult Function(String takeProfit) updateTakeProfit,
    required TResult Function(String stopLoss) updateStopLoss,
    required TResult Function(PositionType positionType) updatePositionType,
    required TResult Function(FeeMode feeMode) updateFeeMode,
    required TResult Function(String closePositionSize) updateClosePositionSize,
    required TResult Function() setClosePositionSizeToMax,
    required TResult Function(OrderWay orderWay) submitOpenOrder,
    required TResult Function(OrderWay orderWay) submitCloseOrder,
    required TResult Function() changeFavState,
    required TResult Function(Map<String, CrossEquityItem> crossEquity)
        updateCrossEquity,
    required TResult Function(String value) updateKLineGranularity,
    required TResult Function(IndicatorType? value) updateKLineMainIndicator,
    required TResult Function(SubChartType? value) updateKLineSubIndicator,
    required TResult Function(CandlestickStyleType? value)
        updateKLineCandlestickStyle,
    required TResult Function() toggleShowOrderConfirm,
    required TResult Function() disableShowOrderConfirm,
    required TResult Function(TradeFillItem tradeFill) updateTradeFill,
    required TResult Function(int currentMaxLeverage, int newMaxLeverage)
        updateNewMaxLeverage,
    required TResult Function() toggleUseAutoSwitchToMaxLeverage,
    required TResult Function(String pairId) updateCollateral,
    required TResult Function() toggleMaxLeverageChangeAlert,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that.pairId);
      case UpdateTicker():
        return updateTicker(_that.pairId, _that.singleTicker);
      case UpdatePositions():
        return updatePositions(_that.newPositions);
      case UpdateUserAssets():
        return updateUserAssets(_that.userAssets);
      case UpdateLeverage():
        return updateLeverage(_that.leverage);
      case UpdatePositionMode():
        return updatePositionMode(_that.positionMode);
      case UpdateCollateralCoin():
        return updateCollateralCoin(_that.collateral);
      case UpdateOrderType():
        return updateOrderType(_that.orderType);
      case UpdateOpenOrderType():
        return updateOpenOrderType(_that.openOrderType);
      case UpdateLimitOrderPrice():
        return updateLimitOrderPrice(_that.limitOrderPrice);
      case UpdateCollateralAmountOfU():
        return updateCollateralAmountOfU(_that.collateralAmountOfU);
      case UpdateTpSlType():
        return updateTpSlType(_that.tpslType);
      case UpdateTakeProfit():
        return updateTakeProfit(_that.takeProfit);
      case UpdateStopLoss():
        return updateStopLoss(_that.stopLoss);
      case UpdatePositionType():
        return updatePositionType(_that.positionType);
      case UpdateFeeMode():
        return updateFeeMode(_that.feeMode);
      case UpdateClosePositionSize():
        return updateClosePositionSize(_that.closePositionSize);
      case SetClosePositionSizeToMax():
        return setClosePositionSizeToMax();
      case SubmitOpenOrder():
        return submitOpenOrder(_that.orderWay);
      case SubmitCloseOrder():
        return submitCloseOrder(_that.orderWay);
      case ChangeFavState():
        return changeFavState();
      case UpdateCrossEquity():
        return updateCrossEquity(_that.crossEquity);
      case UpdateKLineGranularity():
        return updateKLineGranularity(_that.value);
      case UpdateKLineMainIndicator():
        return updateKLineMainIndicator(_that.value);
      case UpdateKLineSubIndicator():
        return updateKLineSubIndicator(_that.value);
      case UpdateKLineCandlestickStyle():
        return updateKLineCandlestickStyle(_that.value);
      case ToggleShowOrderConfirm():
        return toggleShowOrderConfirm();
      case DisableShowOrderConfirm():
        return disableShowOrderConfirm();
      case UpdateTradeFill():
        return updateTradeFill(_that.tradeFill);
      case UpdateNewMaxLeverage():
        return updateNewMaxLeverage(
            _that.currentMaxLeverage, _that.newMaxLeverage);
      case ToggleUseAutoSwitchToMaxLeverage():
        return toggleUseAutoSwitchToMaxLeverage();
      case UpdateCollateral():
        return updateCollateral(_that.pairId);
      case ToggleMaxLeverageChangeAlert():
        return toggleMaxLeverageChangeAlert();
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String? pairId)? initialize,
    TResult? Function(String pairId, SingleTicker singleTicker)? updateTicker,
    TResult? Function(List<PositionItem> newPositions)? updatePositions,
    TResult? Function(UserAssets userAssets)? updateUserAssets,
    TResult? Function(String leverage)? updateLeverage,
    TResult? Function(PositionMode positionMode)? updatePositionMode,
    TResult? Function(TradeCollateralListItem collateral)? updateCollateralCoin,
    TResult? Function(OrderType orderType)? updateOrderType,
    TResult? Function(OpenOrderType openOrderType)? updateOpenOrderType,
    TResult? Function(String limitOrderPrice)? updateLimitOrderPrice,
    TResult? Function(String collateralAmountOfU)? updateCollateralAmountOfU,
    TResult? Function(TpSlType tpslType)? updateTpSlType,
    TResult? Function(String takeProfit)? updateTakeProfit,
    TResult? Function(String stopLoss)? updateStopLoss,
    TResult? Function(PositionType positionType)? updatePositionType,
    TResult? Function(FeeMode feeMode)? updateFeeMode,
    TResult? Function(String closePositionSize)? updateClosePositionSize,
    TResult? Function()? setClosePositionSizeToMax,
    TResult? Function(OrderWay orderWay)? submitOpenOrder,
    TResult? Function(OrderWay orderWay)? submitCloseOrder,
    TResult? Function()? changeFavState,
    TResult? Function(Map<String, CrossEquityItem> crossEquity)?
        updateCrossEquity,
    TResult? Function(String value)? updateKLineGranularity,
    TResult? Function(IndicatorType? value)? updateKLineMainIndicator,
    TResult? Function(SubChartType? value)? updateKLineSubIndicator,
    TResult? Function(CandlestickStyleType? value)? updateKLineCandlestickStyle,
    TResult? Function()? toggleShowOrderConfirm,
    TResult? Function()? disableShowOrderConfirm,
    TResult? Function(TradeFillItem tradeFill)? updateTradeFill,
    TResult? Function(int currentMaxLeverage, int newMaxLeverage)?
        updateNewMaxLeverage,
    TResult? Function()? toggleUseAutoSwitchToMaxLeverage,
    TResult? Function(String pairId)? updateCollateral,
    TResult? Function()? toggleMaxLeverageChangeAlert,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.pairId);
      case UpdateTicker() when updateTicker != null:
        return updateTicker(_that.pairId, _that.singleTicker);
      case UpdatePositions() when updatePositions != null:
        return updatePositions(_that.newPositions);
      case UpdateUserAssets() when updateUserAssets != null:
        return updateUserAssets(_that.userAssets);
      case UpdateLeverage() when updateLeverage != null:
        return updateLeverage(_that.leverage);
      case UpdatePositionMode() when updatePositionMode != null:
        return updatePositionMode(_that.positionMode);
      case UpdateCollateralCoin() when updateCollateralCoin != null:
        return updateCollateralCoin(_that.collateral);
      case UpdateOrderType() when updateOrderType != null:
        return updateOrderType(_that.orderType);
      case UpdateOpenOrderType() when updateOpenOrderType != null:
        return updateOpenOrderType(_that.openOrderType);
      case UpdateLimitOrderPrice() when updateLimitOrderPrice != null:
        return updateLimitOrderPrice(_that.limitOrderPrice);
      case UpdateCollateralAmountOfU() when updateCollateralAmountOfU != null:
        return updateCollateralAmountOfU(_that.collateralAmountOfU);
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that.tpslType);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that.takeProfit);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that.stopLoss);
      case UpdatePositionType() when updatePositionType != null:
        return updatePositionType(_that.positionType);
      case UpdateFeeMode() when updateFeeMode != null:
        return updateFeeMode(_that.feeMode);
      case UpdateClosePositionSize() when updateClosePositionSize != null:
        return updateClosePositionSize(_that.closePositionSize);
      case SetClosePositionSizeToMax() when setClosePositionSizeToMax != null:
        return setClosePositionSizeToMax();
      case SubmitOpenOrder() when submitOpenOrder != null:
        return submitOpenOrder(_that.orderWay);
      case SubmitCloseOrder() when submitCloseOrder != null:
        return submitCloseOrder(_that.orderWay);
      case ChangeFavState() when changeFavState != null:
        return changeFavState();
      case UpdateCrossEquity() when updateCrossEquity != null:
        return updateCrossEquity(_that.crossEquity);
      case UpdateKLineGranularity() when updateKLineGranularity != null:
        return updateKLineGranularity(_that.value);
      case UpdateKLineMainIndicator() when updateKLineMainIndicator != null:
        return updateKLineMainIndicator(_that.value);
      case UpdateKLineSubIndicator() when updateKLineSubIndicator != null:
        return updateKLineSubIndicator(_that.value);
      case UpdateKLineCandlestickStyle()
          when updateKLineCandlestickStyle != null:
        return updateKLineCandlestickStyle(_that.value);
      case ToggleShowOrderConfirm() when toggleShowOrderConfirm != null:
        return toggleShowOrderConfirm();
      case DisableShowOrderConfirm() when disableShowOrderConfirm != null:
        return disableShowOrderConfirm();
      case UpdateTradeFill() when updateTradeFill != null:
        return updateTradeFill(_that.tradeFill);
      case UpdateNewMaxLeverage() when updateNewMaxLeverage != null:
        return updateNewMaxLeverage(
            _that.currentMaxLeverage, _that.newMaxLeverage);
      case ToggleUseAutoSwitchToMaxLeverage()
          when toggleUseAutoSwitchToMaxLeverage != null:
        return toggleUseAutoSwitchToMaxLeverage();
      case UpdateCollateral() when updateCollateral != null:
        return updateCollateral(_that.pairId);
      case ToggleMaxLeverageChangeAlert()
          when toggleMaxLeverageChangeAlert != null:
        return toggleMaxLeverageChangeAlert();
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initialize implements TradeEvent {
  const Initialize(this.pairId);

  final String? pairId;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InitializeCopyWith<Initialize> get copyWith =>
      _$InitializeCopyWithImpl<Initialize>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Initialize &&
            (identical(other.pairId, pairId) || other.pairId == pairId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pairId);

  @override
  String toString() {
    return 'TradeEvent.initialize(pairId: $pairId)';
  }
}

/// @nodoc
abstract mixin class $InitializeCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $InitializeCopyWith(
          Initialize value, $Res Function(Initialize) _then) =
      _$InitializeCopyWithImpl;
  @useResult
  $Res call({String? pairId});
}

/// @nodoc
class _$InitializeCopyWithImpl<$Res> implements $InitializeCopyWith<$Res> {
  _$InitializeCopyWithImpl(this._self, this._then);

  final Initialize _self;
  final $Res Function(Initialize) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = freezed,
  }) {
    return _then(Initialize(
      freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class UpdateTicker implements TradeEvent {
  const UpdateTicker(this.pairId, this.singleTicker);

  final String pairId;
  final SingleTicker singleTicker;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateTickerCopyWith<UpdateTicker> get copyWith =>
      _$UpdateTickerCopyWithImpl<UpdateTicker>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateTicker &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.singleTicker, singleTicker) ||
                other.singleTicker == singleTicker));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pairId, singleTicker);

  @override
  String toString() {
    return 'TradeEvent.updateTicker(pairId: $pairId, singleTicker: $singleTicker)';
  }
}

/// @nodoc
abstract mixin class $UpdateTickerCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateTickerCopyWith(
          UpdateTicker value, $Res Function(UpdateTicker) _then) =
      _$UpdateTickerCopyWithImpl;
  @useResult
  $Res call({String pairId, SingleTicker singleTicker});

  $SingleTickerCopyWith<$Res> get singleTicker;
}

/// @nodoc
class _$UpdateTickerCopyWithImpl<$Res> implements $UpdateTickerCopyWith<$Res> {
  _$UpdateTickerCopyWithImpl(this._self, this._then);

  final UpdateTicker _self;
  final $Res Function(UpdateTicker) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = null,
    Object? singleTicker = null,
  }) {
    return _then(UpdateTicker(
      null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
      null == singleTicker
          ? _self.singleTicker
          : singleTicker // ignore: cast_nullable_to_non_nullable
              as SingleTicker,
    ));
  }

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SingleTickerCopyWith<$Res> get singleTicker {
    return $SingleTickerCopyWith<$Res>(_self.singleTicker, (value) {
      return _then(_self.copyWith(singleTicker: value));
    });
  }
}

/// @nodoc

class UpdatePositions implements TradeEvent {
  const UpdatePositions(final List<PositionItem> newPositions)
      : _newPositions = newPositions;

  final List<PositionItem> _newPositions;
  List<PositionItem> get newPositions {
    if (_newPositions is EqualUnmodifiableListView) return _newPositions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_newPositions);
  }

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdatePositionsCopyWith<UpdatePositions> get copyWith =>
      _$UpdatePositionsCopyWithImpl<UpdatePositions>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdatePositions &&
            const DeepCollectionEquality()
                .equals(other._newPositions, _newPositions));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_newPositions));

  @override
  String toString() {
    return 'TradeEvent.updatePositions(newPositions: $newPositions)';
  }
}

/// @nodoc
abstract mixin class $UpdatePositionsCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdatePositionsCopyWith(
          UpdatePositions value, $Res Function(UpdatePositions) _then) =
      _$UpdatePositionsCopyWithImpl;
  @useResult
  $Res call({List<PositionItem> newPositions});
}

/// @nodoc
class _$UpdatePositionsCopyWithImpl<$Res>
    implements $UpdatePositionsCopyWith<$Res> {
  _$UpdatePositionsCopyWithImpl(this._self, this._then);

  final UpdatePositions _self;
  final $Res Function(UpdatePositions) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? newPositions = null,
  }) {
    return _then(UpdatePositions(
      null == newPositions
          ? _self._newPositions
          : newPositions // ignore: cast_nullable_to_non_nullable
              as List<PositionItem>,
    ));
  }
}

/// @nodoc

class UpdateUserAssets implements TradeEvent {
  const UpdateUserAssets(this.userAssets);

  final UserAssets userAssets;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateUserAssetsCopyWith<UpdateUserAssets> get copyWith =>
      _$UpdateUserAssetsCopyWithImpl<UpdateUserAssets>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateUserAssets &&
            (identical(other.userAssets, userAssets) ||
                other.userAssets == userAssets));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userAssets);

  @override
  String toString() {
    return 'TradeEvent.updateUserAssets(userAssets: $userAssets)';
  }
}

/// @nodoc
abstract mixin class $UpdateUserAssetsCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateUserAssetsCopyWith(
          UpdateUserAssets value, $Res Function(UpdateUserAssets) _then) =
      _$UpdateUserAssetsCopyWithImpl;
  @useResult
  $Res call({UserAssets userAssets});

  $UserAssetsCopyWith<$Res> get userAssets;
}

/// @nodoc
class _$UpdateUserAssetsCopyWithImpl<$Res>
    implements $UpdateUserAssetsCopyWith<$Res> {
  _$UpdateUserAssetsCopyWithImpl(this._self, this._then);

  final UpdateUserAssets _self;
  final $Res Function(UpdateUserAssets) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userAssets = null,
  }) {
    return _then(UpdateUserAssets(
      null == userAssets
          ? _self.userAssets
          : userAssets // ignore: cast_nullable_to_non_nullable
              as UserAssets,
    ));
  }

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserAssetsCopyWith<$Res> get userAssets {
    return $UserAssetsCopyWith<$Res>(_self.userAssets, (value) {
      return _then(_self.copyWith(userAssets: value));
    });
  }
}

/// @nodoc

class UpdateLeverage implements TradeEvent {
  const UpdateLeverage(this.leverage);

  final String leverage;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateLeverageCopyWith<UpdateLeverage> get copyWith =>
      _$UpdateLeverageCopyWithImpl<UpdateLeverage>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateLeverage &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, leverage);

  @override
  String toString() {
    return 'TradeEvent.updateLeverage(leverage: $leverage)';
  }
}

/// @nodoc
abstract mixin class $UpdateLeverageCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateLeverageCopyWith(
          UpdateLeverage value, $Res Function(UpdateLeverage) _then) =
      _$UpdateLeverageCopyWithImpl;
  @useResult
  $Res call({String leverage});
}

/// @nodoc
class _$UpdateLeverageCopyWithImpl<$Res>
    implements $UpdateLeverageCopyWith<$Res> {
  _$UpdateLeverageCopyWithImpl(this._self, this._then);

  final UpdateLeverage _self;
  final $Res Function(UpdateLeverage) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? leverage = null,
  }) {
    return _then(UpdateLeverage(
      null == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdatePositionMode implements TradeEvent {
  const UpdatePositionMode(this.positionMode);

  final PositionMode positionMode;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdatePositionModeCopyWith<UpdatePositionMode> get copyWith =>
      _$UpdatePositionModeCopyWithImpl<UpdatePositionMode>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdatePositionMode &&
            (identical(other.positionMode, positionMode) ||
                other.positionMode == positionMode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionMode);

  @override
  String toString() {
    return 'TradeEvent.updatePositionMode(positionMode: $positionMode)';
  }
}

/// @nodoc
abstract mixin class $UpdatePositionModeCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdatePositionModeCopyWith(
          UpdatePositionMode value, $Res Function(UpdatePositionMode) _then) =
      _$UpdatePositionModeCopyWithImpl;
  @useResult
  $Res call({PositionMode positionMode});
}

/// @nodoc
class _$UpdatePositionModeCopyWithImpl<$Res>
    implements $UpdatePositionModeCopyWith<$Res> {
  _$UpdatePositionModeCopyWithImpl(this._self, this._then);

  final UpdatePositionMode _self;
  final $Res Function(UpdatePositionMode) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionMode = null,
  }) {
    return _then(UpdatePositionMode(
      null == positionMode
          ? _self.positionMode
          : positionMode // ignore: cast_nullable_to_non_nullable
              as PositionMode,
    ));
  }
}

/// @nodoc

class UpdateCollateralCoin implements TradeEvent {
  const UpdateCollateralCoin(this.collateral);

  final TradeCollateralListItem collateral;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateCollateralCoinCopyWith<UpdateCollateralCoin> get copyWith =>
      _$UpdateCollateralCoinCopyWithImpl<UpdateCollateralCoin>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateCollateralCoin &&
            (identical(other.collateral, collateral) ||
                other.collateral == collateral));
  }

  @override
  int get hashCode => Object.hash(runtimeType, collateral);

  @override
  String toString() {
    return 'TradeEvent.updateCollateralCoin(collateral: $collateral)';
  }
}

/// @nodoc
abstract mixin class $UpdateCollateralCoinCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateCollateralCoinCopyWith(UpdateCollateralCoin value,
          $Res Function(UpdateCollateralCoin) _then) =
      _$UpdateCollateralCoinCopyWithImpl;
  @useResult
  $Res call({TradeCollateralListItem collateral});

  $TradeCollateralListItemCopyWith<$Res> get collateral;
}

/// @nodoc
class _$UpdateCollateralCoinCopyWithImpl<$Res>
    implements $UpdateCollateralCoinCopyWith<$Res> {
  _$UpdateCollateralCoinCopyWithImpl(this._self, this._then);

  final UpdateCollateralCoin _self;
  final $Res Function(UpdateCollateralCoin) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? collateral = null,
  }) {
    return _then(UpdateCollateralCoin(
      null == collateral
          ? _self.collateral
          : collateral // ignore: cast_nullable_to_non_nullable
              as TradeCollateralListItem,
    ));
  }

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TradeCollateralListItemCopyWith<$Res> get collateral {
    return $TradeCollateralListItemCopyWith<$Res>(_self.collateral, (value) {
      return _then(_self.copyWith(collateral: value));
    });
  }
}

/// @nodoc

class UpdateOrderType implements TradeEvent {
  const UpdateOrderType(this.orderType);

  final OrderType orderType;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateOrderTypeCopyWith<UpdateOrderType> get copyWith =>
      _$UpdateOrderTypeCopyWithImpl<UpdateOrderType>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateOrderType &&
            (identical(other.orderType, orderType) ||
                other.orderType == orderType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderType);

  @override
  String toString() {
    return 'TradeEvent.updateOrderType(orderType: $orderType)';
  }
}

/// @nodoc
abstract mixin class $UpdateOrderTypeCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateOrderTypeCopyWith(
          UpdateOrderType value, $Res Function(UpdateOrderType) _then) =
      _$UpdateOrderTypeCopyWithImpl;
  @useResult
  $Res call({OrderType orderType});
}

/// @nodoc
class _$UpdateOrderTypeCopyWithImpl<$Res>
    implements $UpdateOrderTypeCopyWith<$Res> {
  _$UpdateOrderTypeCopyWithImpl(this._self, this._then);

  final UpdateOrderType _self;
  final $Res Function(UpdateOrderType) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? orderType = null,
  }) {
    return _then(UpdateOrderType(
      null == orderType
          ? _self.orderType
          : orderType // ignore: cast_nullable_to_non_nullable
              as OrderType,
    ));
  }
}

/// @nodoc

class UpdateOpenOrderType implements TradeEvent {
  const UpdateOpenOrderType(this.openOrderType);

  final OpenOrderType openOrderType;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateOpenOrderTypeCopyWith<UpdateOpenOrderType> get copyWith =>
      _$UpdateOpenOrderTypeCopyWithImpl<UpdateOpenOrderType>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateOpenOrderType &&
            (identical(other.openOrderType, openOrderType) ||
                other.openOrderType == openOrderType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, openOrderType);

  @override
  String toString() {
    return 'TradeEvent.updateOpenOrderType(openOrderType: $openOrderType)';
  }
}

/// @nodoc
abstract mixin class $UpdateOpenOrderTypeCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateOpenOrderTypeCopyWith(
          UpdateOpenOrderType value, $Res Function(UpdateOpenOrderType) _then) =
      _$UpdateOpenOrderTypeCopyWithImpl;
  @useResult
  $Res call({OpenOrderType openOrderType});
}

/// @nodoc
class _$UpdateOpenOrderTypeCopyWithImpl<$Res>
    implements $UpdateOpenOrderTypeCopyWith<$Res> {
  _$UpdateOpenOrderTypeCopyWithImpl(this._self, this._then);

  final UpdateOpenOrderType _self;
  final $Res Function(UpdateOpenOrderType) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? openOrderType = null,
  }) {
    return _then(UpdateOpenOrderType(
      null == openOrderType
          ? _self.openOrderType
          : openOrderType // ignore: cast_nullable_to_non_nullable
              as OpenOrderType,
    ));
  }
}

/// @nodoc

class UpdateLimitOrderPrice implements TradeEvent {
  const UpdateLimitOrderPrice(this.limitOrderPrice);

  final String limitOrderPrice;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateLimitOrderPriceCopyWith<UpdateLimitOrderPrice> get copyWith =>
      _$UpdateLimitOrderPriceCopyWithImpl<UpdateLimitOrderPrice>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateLimitOrderPrice &&
            (identical(other.limitOrderPrice, limitOrderPrice) ||
                other.limitOrderPrice == limitOrderPrice));
  }

  @override
  int get hashCode => Object.hash(runtimeType, limitOrderPrice);

  @override
  String toString() {
    return 'TradeEvent.updateLimitOrderPrice(limitOrderPrice: $limitOrderPrice)';
  }
}

/// @nodoc
abstract mixin class $UpdateLimitOrderPriceCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateLimitOrderPriceCopyWith(UpdateLimitOrderPrice value,
          $Res Function(UpdateLimitOrderPrice) _then) =
      _$UpdateLimitOrderPriceCopyWithImpl;
  @useResult
  $Res call({String limitOrderPrice});
}

/// @nodoc
class _$UpdateLimitOrderPriceCopyWithImpl<$Res>
    implements $UpdateLimitOrderPriceCopyWith<$Res> {
  _$UpdateLimitOrderPriceCopyWithImpl(this._self, this._then);

  final UpdateLimitOrderPrice _self;
  final $Res Function(UpdateLimitOrderPrice) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? limitOrderPrice = null,
  }) {
    return _then(UpdateLimitOrderPrice(
      null == limitOrderPrice
          ? _self.limitOrderPrice
          : limitOrderPrice // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateCollateralAmountOfU implements TradeEvent {
  const UpdateCollateralAmountOfU(this.collateralAmountOfU);

  final String collateralAmountOfU;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateCollateralAmountOfUCopyWith<UpdateCollateralAmountOfU> get copyWith =>
      _$UpdateCollateralAmountOfUCopyWithImpl<UpdateCollateralAmountOfU>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateCollateralAmountOfU &&
            (identical(other.collateralAmountOfU, collateralAmountOfU) ||
                other.collateralAmountOfU == collateralAmountOfU));
  }

  @override
  int get hashCode => Object.hash(runtimeType, collateralAmountOfU);

  @override
  String toString() {
    return 'TradeEvent.updateCollateralAmountOfU(collateralAmountOfU: $collateralAmountOfU)';
  }
}

/// @nodoc
abstract mixin class $UpdateCollateralAmountOfUCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateCollateralAmountOfUCopyWith(UpdateCollateralAmountOfU value,
          $Res Function(UpdateCollateralAmountOfU) _then) =
      _$UpdateCollateralAmountOfUCopyWithImpl;
  @useResult
  $Res call({String collateralAmountOfU});
}

/// @nodoc
class _$UpdateCollateralAmountOfUCopyWithImpl<$Res>
    implements $UpdateCollateralAmountOfUCopyWith<$Res> {
  _$UpdateCollateralAmountOfUCopyWithImpl(this._self, this._then);

  final UpdateCollateralAmountOfU _self;
  final $Res Function(UpdateCollateralAmountOfU) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? collateralAmountOfU = null,
  }) {
    return _then(UpdateCollateralAmountOfU(
      null == collateralAmountOfU
          ? _self.collateralAmountOfU
          : collateralAmountOfU // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateTpSlType implements TradeEvent {
  const UpdateTpSlType(this.tpslType);

  final TpSlType tpslType;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateTpSlTypeCopyWith<UpdateTpSlType> get copyWith =>
      _$UpdateTpSlTypeCopyWithImpl<UpdateTpSlType>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateTpSlType &&
            (identical(other.tpslType, tpslType) ||
                other.tpslType == tpslType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, tpslType);

  @override
  String toString() {
    return 'TradeEvent.updateTpSlType(tpslType: $tpslType)';
  }
}

/// @nodoc
abstract mixin class $UpdateTpSlTypeCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateTpSlTypeCopyWith(
          UpdateTpSlType value, $Res Function(UpdateTpSlType) _then) =
      _$UpdateTpSlTypeCopyWithImpl;
  @useResult
  $Res call({TpSlType tpslType});
}

/// @nodoc
class _$UpdateTpSlTypeCopyWithImpl<$Res>
    implements $UpdateTpSlTypeCopyWith<$Res> {
  _$UpdateTpSlTypeCopyWithImpl(this._self, this._then);

  final UpdateTpSlType _self;
  final $Res Function(UpdateTpSlType) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tpslType = null,
  }) {
    return _then(UpdateTpSlType(
      null == tpslType
          ? _self.tpslType
          : tpslType // ignore: cast_nullable_to_non_nullable
              as TpSlType,
    ));
  }
}

/// @nodoc

class UpdateTakeProfit implements TradeEvent {
  const UpdateTakeProfit(this.takeProfit);

  final String takeProfit;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateTakeProfitCopyWith<UpdateTakeProfit> get copyWith =>
      _$UpdateTakeProfitCopyWithImpl<UpdateTakeProfit>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateTakeProfit &&
            (identical(other.takeProfit, takeProfit) ||
                other.takeProfit == takeProfit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, takeProfit);

  @override
  String toString() {
    return 'TradeEvent.updateTakeProfit(takeProfit: $takeProfit)';
  }
}

/// @nodoc
abstract mixin class $UpdateTakeProfitCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateTakeProfitCopyWith(
          UpdateTakeProfit value, $Res Function(UpdateTakeProfit) _then) =
      _$UpdateTakeProfitCopyWithImpl;
  @useResult
  $Res call({String takeProfit});
}

/// @nodoc
class _$UpdateTakeProfitCopyWithImpl<$Res>
    implements $UpdateTakeProfitCopyWith<$Res> {
  _$UpdateTakeProfitCopyWithImpl(this._self, this._then);

  final UpdateTakeProfit _self;
  final $Res Function(UpdateTakeProfit) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? takeProfit = null,
  }) {
    return _then(UpdateTakeProfit(
      null == takeProfit
          ? _self.takeProfit
          : takeProfit // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateStopLoss implements TradeEvent {
  const UpdateStopLoss(this.stopLoss);

  final String stopLoss;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateStopLossCopyWith<UpdateStopLoss> get copyWith =>
      _$UpdateStopLossCopyWithImpl<UpdateStopLoss>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateStopLoss &&
            (identical(other.stopLoss, stopLoss) ||
                other.stopLoss == stopLoss));
  }

  @override
  int get hashCode => Object.hash(runtimeType, stopLoss);

  @override
  String toString() {
    return 'TradeEvent.updateStopLoss(stopLoss: $stopLoss)';
  }
}

/// @nodoc
abstract mixin class $UpdateStopLossCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateStopLossCopyWith(
          UpdateStopLoss value, $Res Function(UpdateStopLoss) _then) =
      _$UpdateStopLossCopyWithImpl;
  @useResult
  $Res call({String stopLoss});
}

/// @nodoc
class _$UpdateStopLossCopyWithImpl<$Res>
    implements $UpdateStopLossCopyWith<$Res> {
  _$UpdateStopLossCopyWithImpl(this._self, this._then);

  final UpdateStopLoss _self;
  final $Res Function(UpdateStopLoss) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? stopLoss = null,
  }) {
    return _then(UpdateStopLoss(
      null == stopLoss
          ? _self.stopLoss
          : stopLoss // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdatePositionType implements TradeEvent {
  const UpdatePositionType(this.positionType);

  final PositionType positionType;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdatePositionTypeCopyWith<UpdatePositionType> get copyWith =>
      _$UpdatePositionTypeCopyWithImpl<UpdatePositionType>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdatePositionType &&
            (identical(other.positionType, positionType) ||
                other.positionType == positionType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionType);

  @override
  String toString() {
    return 'TradeEvent.updatePositionType(positionType: $positionType)';
  }
}

/// @nodoc
abstract mixin class $UpdatePositionTypeCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdatePositionTypeCopyWith(
          UpdatePositionType value, $Res Function(UpdatePositionType) _then) =
      _$UpdatePositionTypeCopyWithImpl;
  @useResult
  $Res call({PositionType positionType});
}

/// @nodoc
class _$UpdatePositionTypeCopyWithImpl<$Res>
    implements $UpdatePositionTypeCopyWith<$Res> {
  _$UpdatePositionTypeCopyWithImpl(this._self, this._then);

  final UpdatePositionType _self;
  final $Res Function(UpdatePositionType) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionType = null,
  }) {
    return _then(UpdatePositionType(
      null == positionType
          ? _self.positionType
          : positionType // ignore: cast_nullable_to_non_nullable
              as PositionType,
    ));
  }
}

/// @nodoc

class UpdateFeeMode implements TradeEvent {
  const UpdateFeeMode(this.feeMode);

  final FeeMode feeMode;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateFeeModeCopyWith<UpdateFeeMode> get copyWith =>
      _$UpdateFeeModeCopyWithImpl<UpdateFeeMode>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateFeeMode &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode));
  }

  @override
  int get hashCode => Object.hash(runtimeType, feeMode);

  @override
  String toString() {
    return 'TradeEvent.updateFeeMode(feeMode: $feeMode)';
  }
}

/// @nodoc
abstract mixin class $UpdateFeeModeCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateFeeModeCopyWith(
          UpdateFeeMode value, $Res Function(UpdateFeeMode) _then) =
      _$UpdateFeeModeCopyWithImpl;
  @useResult
  $Res call({FeeMode feeMode});
}

/// @nodoc
class _$UpdateFeeModeCopyWithImpl<$Res>
    implements $UpdateFeeModeCopyWith<$Res> {
  _$UpdateFeeModeCopyWithImpl(this._self, this._then);

  final UpdateFeeMode _self;
  final $Res Function(UpdateFeeMode) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? feeMode = null,
  }) {
    return _then(UpdateFeeMode(
      null == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as FeeMode,
    ));
  }
}

/// @nodoc

class UpdateClosePositionSize implements TradeEvent {
  const UpdateClosePositionSize(this.closePositionSize);

  final String closePositionSize;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateClosePositionSizeCopyWith<UpdateClosePositionSize> get copyWith =>
      _$UpdateClosePositionSizeCopyWithImpl<UpdateClosePositionSize>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateClosePositionSize &&
            (identical(other.closePositionSize, closePositionSize) ||
                other.closePositionSize == closePositionSize));
  }

  @override
  int get hashCode => Object.hash(runtimeType, closePositionSize);

  @override
  String toString() {
    return 'TradeEvent.updateClosePositionSize(closePositionSize: $closePositionSize)';
  }
}

/// @nodoc
abstract mixin class $UpdateClosePositionSizeCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateClosePositionSizeCopyWith(UpdateClosePositionSize value,
          $Res Function(UpdateClosePositionSize) _then) =
      _$UpdateClosePositionSizeCopyWithImpl;
  @useResult
  $Res call({String closePositionSize});
}

/// @nodoc
class _$UpdateClosePositionSizeCopyWithImpl<$Res>
    implements $UpdateClosePositionSizeCopyWith<$Res> {
  _$UpdateClosePositionSizeCopyWithImpl(this._self, this._then);

  final UpdateClosePositionSize _self;
  final $Res Function(UpdateClosePositionSize) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? closePositionSize = null,
  }) {
    return _then(UpdateClosePositionSize(
      null == closePositionSize
          ? _self.closePositionSize
          : closePositionSize // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SetClosePositionSizeToMax implements TradeEvent {
  const SetClosePositionSizeToMax();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetClosePositionSizeToMax);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TradeEvent.setClosePositionSizeToMax()';
  }
}

/// @nodoc

class SubmitOpenOrder implements TradeEvent {
  const SubmitOpenOrder(this.orderWay);

  final OrderWay orderWay;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitOpenOrderCopyWith<SubmitOpenOrder> get copyWith =>
      _$SubmitOpenOrderCopyWithImpl<SubmitOpenOrder>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitOpenOrder &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderWay);

  @override
  String toString() {
    return 'TradeEvent.submitOpenOrder(orderWay: $orderWay)';
  }
}

/// @nodoc
abstract mixin class $SubmitOpenOrderCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $SubmitOpenOrderCopyWith(
          SubmitOpenOrder value, $Res Function(SubmitOpenOrder) _then) =
      _$SubmitOpenOrderCopyWithImpl;
  @useResult
  $Res call({OrderWay orderWay});
}

/// @nodoc
class _$SubmitOpenOrderCopyWithImpl<$Res>
    implements $SubmitOpenOrderCopyWith<$Res> {
  _$SubmitOpenOrderCopyWithImpl(this._self, this._then);

  final SubmitOpenOrder _self;
  final $Res Function(SubmitOpenOrder) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? orderWay = null,
  }) {
    return _then(SubmitOpenOrder(
      null == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as OrderWay,
    ));
  }
}

/// @nodoc

class SubmitCloseOrder implements TradeEvent {
  const SubmitCloseOrder(this.orderWay);

  final OrderWay orderWay;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitCloseOrderCopyWith<SubmitCloseOrder> get copyWith =>
      _$SubmitCloseOrderCopyWithImpl<SubmitCloseOrder>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitCloseOrder &&
            (identical(other.orderWay, orderWay) ||
                other.orderWay == orderWay));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderWay);

  @override
  String toString() {
    return 'TradeEvent.submitCloseOrder(orderWay: $orderWay)';
  }
}

/// @nodoc
abstract mixin class $SubmitCloseOrderCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $SubmitCloseOrderCopyWith(
          SubmitCloseOrder value, $Res Function(SubmitCloseOrder) _then) =
      _$SubmitCloseOrderCopyWithImpl;
  @useResult
  $Res call({OrderWay orderWay});
}

/// @nodoc
class _$SubmitCloseOrderCopyWithImpl<$Res>
    implements $SubmitCloseOrderCopyWith<$Res> {
  _$SubmitCloseOrderCopyWithImpl(this._self, this._then);

  final SubmitCloseOrder _self;
  final $Res Function(SubmitCloseOrder) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? orderWay = null,
  }) {
    return _then(SubmitCloseOrder(
      null == orderWay
          ? _self.orderWay
          : orderWay // ignore: cast_nullable_to_non_nullable
              as OrderWay,
    ));
  }
}

/// @nodoc

class ChangeFavState implements TradeEvent {
  const ChangeFavState();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChangeFavState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TradeEvent.changeFavState()';
  }
}

/// @nodoc

class UpdateCrossEquity implements TradeEvent {
  const UpdateCrossEquity(final Map<String, CrossEquityItem> crossEquity)
      : _crossEquity = crossEquity;

  final Map<String, CrossEquityItem> _crossEquity;
  Map<String, CrossEquityItem> get crossEquity {
    if (_crossEquity is EqualUnmodifiableMapView) return _crossEquity;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_crossEquity);
  }

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateCrossEquityCopyWith<UpdateCrossEquity> get copyWith =>
      _$UpdateCrossEquityCopyWithImpl<UpdateCrossEquity>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateCrossEquity &&
            const DeepCollectionEquality()
                .equals(other._crossEquity, _crossEquity));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_crossEquity));

  @override
  String toString() {
    return 'TradeEvent.updateCrossEquity(crossEquity: $crossEquity)';
  }
}

/// @nodoc
abstract mixin class $UpdateCrossEquityCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateCrossEquityCopyWith(
          UpdateCrossEquity value, $Res Function(UpdateCrossEquity) _then) =
      _$UpdateCrossEquityCopyWithImpl;
  @useResult
  $Res call({Map<String, CrossEquityItem> crossEquity});
}

/// @nodoc
class _$UpdateCrossEquityCopyWithImpl<$Res>
    implements $UpdateCrossEquityCopyWith<$Res> {
  _$UpdateCrossEquityCopyWithImpl(this._self, this._then);

  final UpdateCrossEquity _self;
  final $Res Function(UpdateCrossEquity) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? crossEquity = null,
  }) {
    return _then(UpdateCrossEquity(
      null == crossEquity
          ? _self._crossEquity
          : crossEquity // ignore: cast_nullable_to_non_nullable
              as Map<String, CrossEquityItem>,
    ));
  }
}

/// @nodoc

class UpdateKLineGranularity implements TradeEvent {
  const UpdateKLineGranularity(this.value);

  final String value;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateKLineGranularityCopyWith<UpdateKLineGranularity> get copyWith =>
      _$UpdateKLineGranularityCopyWithImpl<UpdateKLineGranularity>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateKLineGranularity &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, value);

  @override
  String toString() {
    return 'TradeEvent.updateKLineGranularity(value: $value)';
  }
}

/// @nodoc
abstract mixin class $UpdateKLineGranularityCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateKLineGranularityCopyWith(UpdateKLineGranularity value,
          $Res Function(UpdateKLineGranularity) _then) =
      _$UpdateKLineGranularityCopyWithImpl;
  @useResult
  $Res call({String value});
}

/// @nodoc
class _$UpdateKLineGranularityCopyWithImpl<$Res>
    implements $UpdateKLineGranularityCopyWith<$Res> {
  _$UpdateKLineGranularityCopyWithImpl(this._self, this._then);

  final UpdateKLineGranularity _self;
  final $Res Function(UpdateKLineGranularity) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? value = null,
  }) {
    return _then(UpdateKLineGranularity(
      null == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateKLineMainIndicator implements TradeEvent {
  const UpdateKLineMainIndicator(this.value);

  final IndicatorType? value;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateKLineMainIndicatorCopyWith<UpdateKLineMainIndicator> get copyWith =>
      _$UpdateKLineMainIndicatorCopyWithImpl<UpdateKLineMainIndicator>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateKLineMainIndicator &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, value);

  @override
  String toString() {
    return 'TradeEvent.updateKLineMainIndicator(value: $value)';
  }
}

/// @nodoc
abstract mixin class $UpdateKLineMainIndicatorCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateKLineMainIndicatorCopyWith(UpdateKLineMainIndicator value,
          $Res Function(UpdateKLineMainIndicator) _then) =
      _$UpdateKLineMainIndicatorCopyWithImpl;
  @useResult
  $Res call({IndicatorType? value});
}

/// @nodoc
class _$UpdateKLineMainIndicatorCopyWithImpl<$Res>
    implements $UpdateKLineMainIndicatorCopyWith<$Res> {
  _$UpdateKLineMainIndicatorCopyWithImpl(this._self, this._then);

  final UpdateKLineMainIndicator _self;
  final $Res Function(UpdateKLineMainIndicator) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? value = freezed,
  }) {
    return _then(UpdateKLineMainIndicator(
      freezed == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as IndicatorType?,
    ));
  }
}

/// @nodoc

class UpdateKLineSubIndicator implements TradeEvent {
  const UpdateKLineSubIndicator(this.value);

  final SubChartType? value;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateKLineSubIndicatorCopyWith<UpdateKLineSubIndicator> get copyWith =>
      _$UpdateKLineSubIndicatorCopyWithImpl<UpdateKLineSubIndicator>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateKLineSubIndicator &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, value);

  @override
  String toString() {
    return 'TradeEvent.updateKLineSubIndicator(value: $value)';
  }
}

/// @nodoc
abstract mixin class $UpdateKLineSubIndicatorCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateKLineSubIndicatorCopyWith(UpdateKLineSubIndicator value,
          $Res Function(UpdateKLineSubIndicator) _then) =
      _$UpdateKLineSubIndicatorCopyWithImpl;
  @useResult
  $Res call({SubChartType? value});
}

/// @nodoc
class _$UpdateKLineSubIndicatorCopyWithImpl<$Res>
    implements $UpdateKLineSubIndicatorCopyWith<$Res> {
  _$UpdateKLineSubIndicatorCopyWithImpl(this._self, this._then);

  final UpdateKLineSubIndicator _self;
  final $Res Function(UpdateKLineSubIndicator) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? value = freezed,
  }) {
    return _then(UpdateKLineSubIndicator(
      freezed == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as SubChartType?,
    ));
  }
}

/// @nodoc

class UpdateKLineCandlestickStyle implements TradeEvent {
  const UpdateKLineCandlestickStyle(this.value);

  final CandlestickStyleType? value;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateKLineCandlestickStyleCopyWith<UpdateKLineCandlestickStyle>
      get copyWith => _$UpdateKLineCandlestickStyleCopyWithImpl<
          UpdateKLineCandlestickStyle>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateKLineCandlestickStyle &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, value);

  @override
  String toString() {
    return 'TradeEvent.updateKLineCandlestickStyle(value: $value)';
  }
}

/// @nodoc
abstract mixin class $UpdateKLineCandlestickStyleCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateKLineCandlestickStyleCopyWith(
          UpdateKLineCandlestickStyle value,
          $Res Function(UpdateKLineCandlestickStyle) _then) =
      _$UpdateKLineCandlestickStyleCopyWithImpl;
  @useResult
  $Res call({CandlestickStyleType? value});
}

/// @nodoc
class _$UpdateKLineCandlestickStyleCopyWithImpl<$Res>
    implements $UpdateKLineCandlestickStyleCopyWith<$Res> {
  _$UpdateKLineCandlestickStyleCopyWithImpl(this._self, this._then);

  final UpdateKLineCandlestickStyle _self;
  final $Res Function(UpdateKLineCandlestickStyle) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? value = freezed,
  }) {
    return _then(UpdateKLineCandlestickStyle(
      freezed == value
          ? _self.value
          : value // ignore: cast_nullable_to_non_nullable
              as CandlestickStyleType?,
    ));
  }
}

/// @nodoc

class ToggleShowOrderConfirm implements TradeEvent {
  const ToggleShowOrderConfirm();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ToggleShowOrderConfirm);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TradeEvent.toggleShowOrderConfirm()';
  }
}

/// @nodoc

class DisableShowOrderConfirm implements TradeEvent {
  const DisableShowOrderConfirm();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DisableShowOrderConfirm);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TradeEvent.disableShowOrderConfirm()';
  }
}

/// @nodoc

class UpdateTradeFill implements TradeEvent {
  const UpdateTradeFill(this.tradeFill);

  final TradeFillItem tradeFill;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateTradeFillCopyWith<UpdateTradeFill> get copyWith =>
      _$UpdateTradeFillCopyWithImpl<UpdateTradeFill>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateTradeFill &&
            (identical(other.tradeFill, tradeFill) ||
                other.tradeFill == tradeFill));
  }

  @override
  int get hashCode => Object.hash(runtimeType, tradeFill);

  @override
  String toString() {
    return 'TradeEvent.updateTradeFill(tradeFill: $tradeFill)';
  }
}

/// @nodoc
abstract mixin class $UpdateTradeFillCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateTradeFillCopyWith(
          UpdateTradeFill value, $Res Function(UpdateTradeFill) _then) =
      _$UpdateTradeFillCopyWithImpl;
  @useResult
  $Res call({TradeFillItem tradeFill});

  $TradeFillItemCopyWith<$Res> get tradeFill;
}

/// @nodoc
class _$UpdateTradeFillCopyWithImpl<$Res>
    implements $UpdateTradeFillCopyWith<$Res> {
  _$UpdateTradeFillCopyWithImpl(this._self, this._then);

  final UpdateTradeFill _self;
  final $Res Function(UpdateTradeFill) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tradeFill = null,
  }) {
    return _then(UpdateTradeFill(
      null == tradeFill
          ? _self.tradeFill
          : tradeFill // ignore: cast_nullable_to_non_nullable
              as TradeFillItem,
    ));
  }

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TradeFillItemCopyWith<$Res> get tradeFill {
    return $TradeFillItemCopyWith<$Res>(_self.tradeFill, (value) {
      return _then(_self.copyWith(tradeFill: value));
    });
  }
}

/// @nodoc

class UpdateNewMaxLeverage implements TradeEvent {
  const UpdateNewMaxLeverage(this.currentMaxLeverage, this.newMaxLeverage);

  final int currentMaxLeverage;
  final int newMaxLeverage;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateNewMaxLeverageCopyWith<UpdateNewMaxLeverage> get copyWith =>
      _$UpdateNewMaxLeverageCopyWithImpl<UpdateNewMaxLeverage>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateNewMaxLeverage &&
            (identical(other.currentMaxLeverage, currentMaxLeverage) ||
                other.currentMaxLeverage == currentMaxLeverage) &&
            (identical(other.newMaxLeverage, newMaxLeverage) ||
                other.newMaxLeverage == newMaxLeverage));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, currentMaxLeverage, newMaxLeverage);

  @override
  String toString() {
    return 'TradeEvent.updateNewMaxLeverage(currentMaxLeverage: $currentMaxLeverage, newMaxLeverage: $newMaxLeverage)';
  }
}

/// @nodoc
abstract mixin class $UpdateNewMaxLeverageCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateNewMaxLeverageCopyWith(UpdateNewMaxLeverage value,
          $Res Function(UpdateNewMaxLeverage) _then) =
      _$UpdateNewMaxLeverageCopyWithImpl;
  @useResult
  $Res call({int currentMaxLeverage, int newMaxLeverage});
}

/// @nodoc
class _$UpdateNewMaxLeverageCopyWithImpl<$Res>
    implements $UpdateNewMaxLeverageCopyWith<$Res> {
  _$UpdateNewMaxLeverageCopyWithImpl(this._self, this._then);

  final UpdateNewMaxLeverage _self;
  final $Res Function(UpdateNewMaxLeverage) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? currentMaxLeverage = null,
    Object? newMaxLeverage = null,
  }) {
    return _then(UpdateNewMaxLeverage(
      null == currentMaxLeverage
          ? _self.currentMaxLeverage
          : currentMaxLeverage // ignore: cast_nullable_to_non_nullable
              as int,
      null == newMaxLeverage
          ? _self.newMaxLeverage
          : newMaxLeverage // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ToggleUseAutoSwitchToMaxLeverage implements TradeEvent {
  const ToggleUseAutoSwitchToMaxLeverage();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ToggleUseAutoSwitchToMaxLeverage);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TradeEvent.toggleUseAutoSwitchToMaxLeverage()';
  }
}

/// @nodoc

class UpdateCollateral implements TradeEvent {
  const UpdateCollateral(this.pairId);

  final String pairId;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateCollateralCopyWith<UpdateCollateral> get copyWith =>
      _$UpdateCollateralCopyWithImpl<UpdateCollateral>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateCollateral &&
            (identical(other.pairId, pairId) || other.pairId == pairId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pairId);

  @override
  String toString() {
    return 'TradeEvent.updateCollateral(pairId: $pairId)';
  }
}

/// @nodoc
abstract mixin class $UpdateCollateralCopyWith<$Res>
    implements $TradeEventCopyWith<$Res> {
  factory $UpdateCollateralCopyWith(
          UpdateCollateral value, $Res Function(UpdateCollateral) _then) =
      _$UpdateCollateralCopyWithImpl;
  @useResult
  $Res call({String pairId});
}

/// @nodoc
class _$UpdateCollateralCopyWithImpl<$Res>
    implements $UpdateCollateralCopyWith<$Res> {
  _$UpdateCollateralCopyWithImpl(this._self, this._then);

  final UpdateCollateral _self;
  final $Res Function(UpdateCollateral) _then;

  /// Create a copy of TradeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = null,
  }) {
    return _then(UpdateCollateral(
      null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ToggleMaxLeverageChangeAlert implements TradeEvent {
  const ToggleMaxLeverageChangeAlert();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ToggleMaxLeverageChangeAlert);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'TradeEvent.toggleMaxLeverageChangeAlert()';
  }
}

// dart format on
