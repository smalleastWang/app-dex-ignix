// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_position_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActivePositionEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ActivePositionEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ActivePositionEvent()';
  }
}

/// @nodoc
class $ActivePositionEventCopyWith<$Res> {
  $ActivePositionEventCopyWith(
      ActivePositionEvent _, $Res Function(ActivePositionEvent) __);
}

/// Adds pattern-matching-related methods to [ActivePositionEvent].
extension ActivePositionEventPatterns on ActivePositionEvent {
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
    TResult Function(Initial value)? initial,
    TResult Function(Reverse value)? reverse,
    TResult Function(Close value)? close,
    TResult Function(SaveDontShowCloseOrderConfirm value)?
        saveDontShowCloseOrderConfirm,
    TResult Function(UpdateTpSlType value)? updateTpSlType,
    TResult Function(UpdateTakeProfit value)? updateTakeProfit,
    TResult Function(UpdateStopLoss value)? updateStopLoss,
    TResult Function(ClearTpSl value)? clearTpSl,
    TResult Function(SubmitTpSl value)? submitTpSl,
    TResult Function(UpdateCollateral value)? updateCollateral,
    TResult Function(SubmitCollateral value)? submitCollateral,
    TResult Function(UpdatePairPrice value)? updatePairPrice,
    TResult Function(UpdatePositions value)? updatePositions,
    TResult Function(UpdateSinglePosition value)? updateSinglePosition,
    TResult Function(ResetTpsl value)? resetTpsl,
    TResult Function(UpdateTargetPositionSize value)? updateTargetPositionSize,
    TResult Function(UpdateTargetPositionSizeByPercentage value)?
        updateTargetPositionSizeByPercentage,
    TResult Function(UpdateCrossEquity value)? updateCrossEquity,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case Reverse() when reverse != null:
        return reverse(_that);
      case Close() when close != null:
        return close(_that);
      case SaveDontShowCloseOrderConfirm()
          when saveDontShowCloseOrderConfirm != null:
        return saveDontShowCloseOrderConfirm(_that);
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that);
      case ClearTpSl() when clearTpSl != null:
        return clearTpSl(_that);
      case SubmitTpSl() when submitTpSl != null:
        return submitTpSl(_that);
      case UpdateCollateral() when updateCollateral != null:
        return updateCollateral(_that);
      case SubmitCollateral() when submitCollateral != null:
        return submitCollateral(_that);
      case UpdatePairPrice() when updatePairPrice != null:
        return updatePairPrice(_that);
      case UpdatePositions() when updatePositions != null:
        return updatePositions(_that);
      case UpdateSinglePosition() when updateSinglePosition != null:
        return updateSinglePosition(_that);
      case ResetTpsl() when resetTpsl != null:
        return resetTpsl(_that);
      case UpdateTargetPositionSize() when updateTargetPositionSize != null:
        return updateTargetPositionSize(_that);
      case UpdateTargetPositionSizeByPercentage()
          when updateTargetPositionSizeByPercentage != null:
        return updateTargetPositionSizeByPercentage(_that);
      case UpdateCrossEquity() when updateCrossEquity != null:
        return updateCrossEquity(_that);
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
    required TResult Function(Initial value) initial,
    required TResult Function(Reverse value) reverse,
    required TResult Function(Close value) close,
    required TResult Function(SaveDontShowCloseOrderConfirm value)
        saveDontShowCloseOrderConfirm,
    required TResult Function(UpdateTpSlType value) updateTpSlType,
    required TResult Function(UpdateTakeProfit value) updateTakeProfit,
    required TResult Function(UpdateStopLoss value) updateStopLoss,
    required TResult Function(ClearTpSl value) clearTpSl,
    required TResult Function(SubmitTpSl value) submitTpSl,
    required TResult Function(UpdateCollateral value) updateCollateral,
    required TResult Function(SubmitCollateral value) submitCollateral,
    required TResult Function(UpdatePairPrice value) updatePairPrice,
    required TResult Function(UpdatePositions value) updatePositions,
    required TResult Function(UpdateSinglePosition value) updateSinglePosition,
    required TResult Function(ResetTpsl value) resetTpsl,
    required TResult Function(UpdateTargetPositionSize value)
        updateTargetPositionSize,
    required TResult Function(UpdateTargetPositionSizeByPercentage value)
        updateTargetPositionSizeByPercentage,
    required TResult Function(UpdateCrossEquity value) updateCrossEquity,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial(_that);
      case Reverse():
        return reverse(_that);
      case Close():
        return close(_that);
      case SaveDontShowCloseOrderConfirm():
        return saveDontShowCloseOrderConfirm(_that);
      case UpdateTpSlType():
        return updateTpSlType(_that);
      case UpdateTakeProfit():
        return updateTakeProfit(_that);
      case UpdateStopLoss():
        return updateStopLoss(_that);
      case ClearTpSl():
        return clearTpSl(_that);
      case SubmitTpSl():
        return submitTpSl(_that);
      case UpdateCollateral():
        return updateCollateral(_that);
      case SubmitCollateral():
        return submitCollateral(_that);
      case UpdatePairPrice():
        return updatePairPrice(_that);
      case UpdatePositions():
        return updatePositions(_that);
      case UpdateSinglePosition():
        return updateSinglePosition(_that);
      case ResetTpsl():
        return resetTpsl(_that);
      case UpdateTargetPositionSize():
        return updateTargetPositionSize(_that);
      case UpdateTargetPositionSizeByPercentage():
        return updateTargetPositionSizeByPercentage(_that);
      case UpdateCrossEquity():
        return updateCrossEquity(_that);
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
    TResult? Function(Initial value)? initial,
    TResult? Function(Reverse value)? reverse,
    TResult? Function(Close value)? close,
    TResult? Function(SaveDontShowCloseOrderConfirm value)?
        saveDontShowCloseOrderConfirm,
    TResult? Function(UpdateTpSlType value)? updateTpSlType,
    TResult? Function(UpdateTakeProfit value)? updateTakeProfit,
    TResult? Function(UpdateStopLoss value)? updateStopLoss,
    TResult? Function(ClearTpSl value)? clearTpSl,
    TResult? Function(SubmitTpSl value)? submitTpSl,
    TResult? Function(UpdateCollateral value)? updateCollateral,
    TResult? Function(SubmitCollateral value)? submitCollateral,
    TResult? Function(UpdatePairPrice value)? updatePairPrice,
    TResult? Function(UpdatePositions value)? updatePositions,
    TResult? Function(UpdateSinglePosition value)? updateSinglePosition,
    TResult? Function(ResetTpsl value)? resetTpsl,
    TResult? Function(UpdateTargetPositionSize value)? updateTargetPositionSize,
    TResult? Function(UpdateTargetPositionSizeByPercentage value)?
        updateTargetPositionSizeByPercentage,
    TResult? Function(UpdateCrossEquity value)? updateCrossEquity,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case Reverse() when reverse != null:
        return reverse(_that);
      case Close() when close != null:
        return close(_that);
      case SaveDontShowCloseOrderConfirm()
          when saveDontShowCloseOrderConfirm != null:
        return saveDontShowCloseOrderConfirm(_that);
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that);
      case ClearTpSl() when clearTpSl != null:
        return clearTpSl(_that);
      case SubmitTpSl() when submitTpSl != null:
        return submitTpSl(_that);
      case UpdateCollateral() when updateCollateral != null:
        return updateCollateral(_that);
      case SubmitCollateral() when submitCollateral != null:
        return submitCollateral(_that);
      case UpdatePairPrice() when updatePairPrice != null:
        return updatePairPrice(_that);
      case UpdatePositions() when updatePositions != null:
        return updatePositions(_that);
      case UpdateSinglePosition() when updateSinglePosition != null:
        return updateSinglePosition(_that);
      case ResetTpsl() when resetTpsl != null:
        return resetTpsl(_that);
      case UpdateTargetPositionSize() when updateTargetPositionSize != null:
        return updateTargetPositionSize(_that);
      case UpdateTargetPositionSizeByPercentage()
          when updateTargetPositionSizeByPercentage != null:
        return updateTargetPositionSizeByPercentage(_that);
      case UpdateCrossEquity() when updateCrossEquity != null:
        return updateCrossEquity(_that);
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
    TResult Function()? initial,
    TResult Function(String positionId)? reverse,
    TResult Function(PositionItem positionItem, String? closePositionSize)?
        close,
    TResult Function()? saveDontShowCloseOrderConfirm,
    TResult Function(String positionId, TpSlType tpSlType)? updateTpSlType,
    TResult Function(String positionId, String takeProfit)? updateTakeProfit,
    TResult Function(String positionId, String stopLoss)? updateStopLoss,
    TResult Function(String positionId)? clearTpSl,
    TResult Function(String positionId)? submitTpSl,
    TResult Function(String positionId, bool isAdd, String collateral)?
        updateCollateral,
    TResult Function(String positionId, bool isAdd)? submitCollateral,
    TResult Function(List<PairListItem> pairs)? updatePairPrice,
    TResult Function(List<PositionItem> positions)? updatePositions,
    TResult Function(PositionItem position)? updateSinglePosition,
    TResult Function(String positionId)? resetTpsl,
    TResult Function(String positionId, String targetPositionSize)?
        updateTargetPositionSize,
    TResult Function(String positionId, String percentage)?
        updateTargetPositionSizeByPercentage,
    TResult Function(Map<String, CrossEquityItem> crossEquity)?
        updateCrossEquity,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case Reverse() when reverse != null:
        return reverse(_that.positionId);
      case Close() when close != null:
        return close(_that.positionItem, _that.closePositionSize);
      case SaveDontShowCloseOrderConfirm()
          when saveDontShowCloseOrderConfirm != null:
        return saveDontShowCloseOrderConfirm();
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that.positionId, _that.tpSlType);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that.positionId, _that.takeProfit);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that.positionId, _that.stopLoss);
      case ClearTpSl() when clearTpSl != null:
        return clearTpSl(_that.positionId);
      case SubmitTpSl() when submitTpSl != null:
        return submitTpSl(_that.positionId);
      case UpdateCollateral() when updateCollateral != null:
        return updateCollateral(
            _that.positionId, _that.isAdd, _that.collateral);
      case SubmitCollateral() when submitCollateral != null:
        return submitCollateral(_that.positionId, _that.isAdd);
      case UpdatePairPrice() when updatePairPrice != null:
        return updatePairPrice(_that.pairs);
      case UpdatePositions() when updatePositions != null:
        return updatePositions(_that.positions);
      case UpdateSinglePosition() when updateSinglePosition != null:
        return updateSinglePosition(_that.position);
      case ResetTpsl() when resetTpsl != null:
        return resetTpsl(_that.positionId);
      case UpdateTargetPositionSize() when updateTargetPositionSize != null:
        return updateTargetPositionSize(
            _that.positionId, _that.targetPositionSize);
      case UpdateTargetPositionSizeByPercentage()
          when updateTargetPositionSizeByPercentage != null:
        return updateTargetPositionSizeByPercentage(
            _that.positionId, _that.percentage);
      case UpdateCrossEquity() when updateCrossEquity != null:
        return updateCrossEquity(_that.crossEquity);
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
    required TResult Function() initial,
    required TResult Function(String positionId) reverse,
    required TResult Function(
            PositionItem positionItem, String? closePositionSize)
        close,
    required TResult Function() saveDontShowCloseOrderConfirm,
    required TResult Function(String positionId, TpSlType tpSlType)
        updateTpSlType,
    required TResult Function(String positionId, String takeProfit)
        updateTakeProfit,
    required TResult Function(String positionId, String stopLoss)
        updateStopLoss,
    required TResult Function(String positionId) clearTpSl,
    required TResult Function(String positionId) submitTpSl,
    required TResult Function(String positionId, bool isAdd, String collateral)
        updateCollateral,
    required TResult Function(String positionId, bool isAdd) submitCollateral,
    required TResult Function(List<PairListItem> pairs) updatePairPrice,
    required TResult Function(List<PositionItem> positions) updatePositions,
    required TResult Function(PositionItem position) updateSinglePosition,
    required TResult Function(String positionId) resetTpsl,
    required TResult Function(String positionId, String targetPositionSize)
        updateTargetPositionSize,
    required TResult Function(String positionId, String percentage)
        updateTargetPositionSizeByPercentage,
    required TResult Function(Map<String, CrossEquityItem> crossEquity)
        updateCrossEquity,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial();
      case Reverse():
        return reverse(_that.positionId);
      case Close():
        return close(_that.positionItem, _that.closePositionSize);
      case SaveDontShowCloseOrderConfirm():
        return saveDontShowCloseOrderConfirm();
      case UpdateTpSlType():
        return updateTpSlType(_that.positionId, _that.tpSlType);
      case UpdateTakeProfit():
        return updateTakeProfit(_that.positionId, _that.takeProfit);
      case UpdateStopLoss():
        return updateStopLoss(_that.positionId, _that.stopLoss);
      case ClearTpSl():
        return clearTpSl(_that.positionId);
      case SubmitTpSl():
        return submitTpSl(_that.positionId);
      case UpdateCollateral():
        return updateCollateral(
            _that.positionId, _that.isAdd, _that.collateral);
      case SubmitCollateral():
        return submitCollateral(_that.positionId, _that.isAdd);
      case UpdatePairPrice():
        return updatePairPrice(_that.pairs);
      case UpdatePositions():
        return updatePositions(_that.positions);
      case UpdateSinglePosition():
        return updateSinglePosition(_that.position);
      case ResetTpsl():
        return resetTpsl(_that.positionId);
      case UpdateTargetPositionSize():
        return updateTargetPositionSize(
            _that.positionId, _that.targetPositionSize);
      case UpdateTargetPositionSizeByPercentage():
        return updateTargetPositionSizeByPercentage(
            _that.positionId, _that.percentage);
      case UpdateCrossEquity():
        return updateCrossEquity(_that.crossEquity);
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
    TResult? Function()? initial,
    TResult? Function(String positionId)? reverse,
    TResult? Function(PositionItem positionItem, String? closePositionSize)?
        close,
    TResult? Function()? saveDontShowCloseOrderConfirm,
    TResult? Function(String positionId, TpSlType tpSlType)? updateTpSlType,
    TResult? Function(String positionId, String takeProfit)? updateTakeProfit,
    TResult? Function(String positionId, String stopLoss)? updateStopLoss,
    TResult? Function(String positionId)? clearTpSl,
    TResult? Function(String positionId)? submitTpSl,
    TResult? Function(String positionId, bool isAdd, String collateral)?
        updateCollateral,
    TResult? Function(String positionId, bool isAdd)? submitCollateral,
    TResult? Function(List<PairListItem> pairs)? updatePairPrice,
    TResult? Function(List<PositionItem> positions)? updatePositions,
    TResult? Function(PositionItem position)? updateSinglePosition,
    TResult? Function(String positionId)? resetTpsl,
    TResult? Function(String positionId, String targetPositionSize)?
        updateTargetPositionSize,
    TResult? Function(String positionId, String percentage)?
        updateTargetPositionSizeByPercentage,
    TResult? Function(Map<String, CrossEquityItem> crossEquity)?
        updateCrossEquity,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case Reverse() when reverse != null:
        return reverse(_that.positionId);
      case Close() when close != null:
        return close(_that.positionItem, _that.closePositionSize);
      case SaveDontShowCloseOrderConfirm()
          when saveDontShowCloseOrderConfirm != null:
        return saveDontShowCloseOrderConfirm();
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that.positionId, _that.tpSlType);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that.positionId, _that.takeProfit);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that.positionId, _that.stopLoss);
      case ClearTpSl() when clearTpSl != null:
        return clearTpSl(_that.positionId);
      case SubmitTpSl() when submitTpSl != null:
        return submitTpSl(_that.positionId);
      case UpdateCollateral() when updateCollateral != null:
        return updateCollateral(
            _that.positionId, _that.isAdd, _that.collateral);
      case SubmitCollateral() when submitCollateral != null:
        return submitCollateral(_that.positionId, _that.isAdd);
      case UpdatePairPrice() when updatePairPrice != null:
        return updatePairPrice(_that.pairs);
      case UpdatePositions() when updatePositions != null:
        return updatePositions(_that.positions);
      case UpdateSinglePosition() when updateSinglePosition != null:
        return updateSinglePosition(_that.position);
      case ResetTpsl() when resetTpsl != null:
        return resetTpsl(_that.positionId);
      case UpdateTargetPositionSize() when updateTargetPositionSize != null:
        return updateTargetPositionSize(
            _that.positionId, _that.targetPositionSize);
      case UpdateTargetPositionSizeByPercentage()
          when updateTargetPositionSizeByPercentage != null:
        return updateTargetPositionSizeByPercentage(
            _that.positionId, _that.percentage);
      case UpdateCrossEquity() when updateCrossEquity != null:
        return updateCrossEquity(_that.crossEquity);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initial implements ActivePositionEvent {
  const Initial();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Initial);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ActivePositionEvent.initial()';
  }
}

/// @nodoc

class Reverse implements ActivePositionEvent {
  const Reverse(this.positionId);

  final String positionId;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReverseCopyWith<Reverse> get copyWith =>
      _$ReverseCopyWithImpl<Reverse>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Reverse &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionId);

  @override
  String toString() {
    return 'ActivePositionEvent.reverse(positionId: $positionId)';
  }
}

/// @nodoc
abstract mixin class $ReverseCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
  factory $ReverseCopyWith(Reverse value, $Res Function(Reverse) _then) =
      _$ReverseCopyWithImpl;
  @useResult
  $Res call({String positionId});
}

/// @nodoc
class _$ReverseCopyWithImpl<$Res> implements $ReverseCopyWith<$Res> {
  _$ReverseCopyWithImpl(this._self, this._then);

  final Reverse _self;
  final $Res Function(Reverse) _then;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
  }) {
    return _then(Reverse(
      null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class Close implements ActivePositionEvent {
  const Close(this.positionItem, {this.closePositionSize});

  final PositionItem positionItem;
  final String? closePositionSize;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CloseCopyWith<Close> get copyWith =>
      _$CloseCopyWithImpl<Close>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Close &&
            (identical(other.positionItem, positionItem) ||
                other.positionItem == positionItem) &&
            (identical(other.closePositionSize, closePositionSize) ||
                other.closePositionSize == closePositionSize));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionItem, closePositionSize);

  @override
  String toString() {
    return 'ActivePositionEvent.close(positionItem: $positionItem, closePositionSize: $closePositionSize)';
  }
}

/// @nodoc
abstract mixin class $CloseCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
  factory $CloseCopyWith(Close value, $Res Function(Close) _then) =
      _$CloseCopyWithImpl;
  @useResult
  $Res call({PositionItem positionItem, String? closePositionSize});

  $PositionItemCopyWith<$Res> get positionItem;
}

/// @nodoc
class _$CloseCopyWithImpl<$Res> implements $CloseCopyWith<$Res> {
  _$CloseCopyWithImpl(this._self, this._then);

  final Close _self;
  final $Res Function(Close) _then;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionItem = null,
    Object? closePositionSize = freezed,
  }) {
    return _then(Close(
      null == positionItem
          ? _self.positionItem
          : positionItem // ignore: cast_nullable_to_non_nullable
              as PositionItem,
      closePositionSize: freezed == closePositionSize
          ? _self.closePositionSize
          : closePositionSize // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PositionItemCopyWith<$Res> get positionItem {
    return $PositionItemCopyWith<$Res>(_self.positionItem, (value) {
      return _then(_self.copyWith(positionItem: value));
    });
  }
}

/// @nodoc

class SaveDontShowCloseOrderConfirm implements ActivePositionEvent {
  const SaveDontShowCloseOrderConfirm();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SaveDontShowCloseOrderConfirm);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ActivePositionEvent.saveDontShowCloseOrderConfirm()';
  }
}

/// @nodoc

class UpdateTpSlType implements ActivePositionEvent {
  const UpdateTpSlType(this.positionId, this.tpSlType);

  final String positionId;
  final TpSlType tpSlType;

  /// Create a copy of ActivePositionEvent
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
            (identical(other.positionId, positionId) ||
                other.positionId == positionId) &&
            (identical(other.tpSlType, tpSlType) ||
                other.tpSlType == tpSlType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionId, tpSlType);

  @override
  String toString() {
    return 'ActivePositionEvent.updateTpSlType(positionId: $positionId, tpSlType: $tpSlType)';
  }
}

/// @nodoc
abstract mixin class $UpdateTpSlTypeCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
  factory $UpdateTpSlTypeCopyWith(
          UpdateTpSlType value, $Res Function(UpdateTpSlType) _then) =
      _$UpdateTpSlTypeCopyWithImpl;
  @useResult
  $Res call({String positionId, TpSlType tpSlType});
}

/// @nodoc
class _$UpdateTpSlTypeCopyWithImpl<$Res>
    implements $UpdateTpSlTypeCopyWith<$Res> {
  _$UpdateTpSlTypeCopyWithImpl(this._self, this._then);

  final UpdateTpSlType _self;
  final $Res Function(UpdateTpSlType) _then;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
    Object? tpSlType = null,
  }) {
    return _then(UpdateTpSlType(
      null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
      null == tpSlType
          ? _self.tpSlType
          : tpSlType // ignore: cast_nullable_to_non_nullable
              as TpSlType,
    ));
  }
}

/// @nodoc

class UpdateTakeProfit implements ActivePositionEvent {
  const UpdateTakeProfit(this.positionId, this.takeProfit);

  final String positionId;
  final String takeProfit;

  /// Create a copy of ActivePositionEvent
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
            (identical(other.positionId, positionId) ||
                other.positionId == positionId) &&
            (identical(other.takeProfit, takeProfit) ||
                other.takeProfit == takeProfit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionId, takeProfit);

  @override
  String toString() {
    return 'ActivePositionEvent.updateTakeProfit(positionId: $positionId, takeProfit: $takeProfit)';
  }
}

/// @nodoc
abstract mixin class $UpdateTakeProfitCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
  factory $UpdateTakeProfitCopyWith(
          UpdateTakeProfit value, $Res Function(UpdateTakeProfit) _then) =
      _$UpdateTakeProfitCopyWithImpl;
  @useResult
  $Res call({String positionId, String takeProfit});
}

/// @nodoc
class _$UpdateTakeProfitCopyWithImpl<$Res>
    implements $UpdateTakeProfitCopyWith<$Res> {
  _$UpdateTakeProfitCopyWithImpl(this._self, this._then);

  final UpdateTakeProfit _self;
  final $Res Function(UpdateTakeProfit) _then;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
    Object? takeProfit = null,
  }) {
    return _then(UpdateTakeProfit(
      null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
      null == takeProfit
          ? _self.takeProfit
          : takeProfit // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateStopLoss implements ActivePositionEvent {
  const UpdateStopLoss(this.positionId, this.stopLoss);

  final String positionId;
  final String stopLoss;

  /// Create a copy of ActivePositionEvent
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
            (identical(other.positionId, positionId) ||
                other.positionId == positionId) &&
            (identical(other.stopLoss, stopLoss) ||
                other.stopLoss == stopLoss));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionId, stopLoss);

  @override
  String toString() {
    return 'ActivePositionEvent.updateStopLoss(positionId: $positionId, stopLoss: $stopLoss)';
  }
}

/// @nodoc
abstract mixin class $UpdateStopLossCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
  factory $UpdateStopLossCopyWith(
          UpdateStopLoss value, $Res Function(UpdateStopLoss) _then) =
      _$UpdateStopLossCopyWithImpl;
  @useResult
  $Res call({String positionId, String stopLoss});
}

/// @nodoc
class _$UpdateStopLossCopyWithImpl<$Res>
    implements $UpdateStopLossCopyWith<$Res> {
  _$UpdateStopLossCopyWithImpl(this._self, this._then);

  final UpdateStopLoss _self;
  final $Res Function(UpdateStopLoss) _then;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
    Object? stopLoss = null,
  }) {
    return _then(UpdateStopLoss(
      null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
      null == stopLoss
          ? _self.stopLoss
          : stopLoss // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ClearTpSl implements ActivePositionEvent {
  const ClearTpSl(this.positionId);

  final String positionId;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClearTpSlCopyWith<ClearTpSl> get copyWith =>
      _$ClearTpSlCopyWithImpl<ClearTpSl>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClearTpSl &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionId);

  @override
  String toString() {
    return 'ActivePositionEvent.clearTpSl(positionId: $positionId)';
  }
}

/// @nodoc
abstract mixin class $ClearTpSlCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
  factory $ClearTpSlCopyWith(ClearTpSl value, $Res Function(ClearTpSl) _then) =
      _$ClearTpSlCopyWithImpl;
  @useResult
  $Res call({String positionId});
}

/// @nodoc
class _$ClearTpSlCopyWithImpl<$Res> implements $ClearTpSlCopyWith<$Res> {
  _$ClearTpSlCopyWithImpl(this._self, this._then);

  final ClearTpSl _self;
  final $Res Function(ClearTpSl) _then;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
  }) {
    return _then(ClearTpSl(
      null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SubmitTpSl implements ActivePositionEvent {
  const SubmitTpSl(this.positionId);

  final String positionId;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitTpSlCopyWith<SubmitTpSl> get copyWith =>
      _$SubmitTpSlCopyWithImpl<SubmitTpSl>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitTpSl &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionId);

  @override
  String toString() {
    return 'ActivePositionEvent.submitTpSl(positionId: $positionId)';
  }
}

/// @nodoc
abstract mixin class $SubmitTpSlCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
  factory $SubmitTpSlCopyWith(
          SubmitTpSl value, $Res Function(SubmitTpSl) _then) =
      _$SubmitTpSlCopyWithImpl;
  @useResult
  $Res call({String positionId});
}

/// @nodoc
class _$SubmitTpSlCopyWithImpl<$Res> implements $SubmitTpSlCopyWith<$Res> {
  _$SubmitTpSlCopyWithImpl(this._self, this._then);

  final SubmitTpSl _self;
  final $Res Function(SubmitTpSl) _then;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
  }) {
    return _then(SubmitTpSl(
      null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateCollateral implements ActivePositionEvent {
  const UpdateCollateral(this.positionId, this.isAdd, this.collateral);

  final String positionId;
  final bool isAdd;
  final String collateral;

  /// Create a copy of ActivePositionEvent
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
            (identical(other.positionId, positionId) ||
                other.positionId == positionId) &&
            (identical(other.isAdd, isAdd) || other.isAdd == isAdd) &&
            (identical(other.collateral, collateral) ||
                other.collateral == collateral));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionId, isAdd, collateral);

  @override
  String toString() {
    return 'ActivePositionEvent.updateCollateral(positionId: $positionId, isAdd: $isAdd, collateral: $collateral)';
  }
}

/// @nodoc
abstract mixin class $UpdateCollateralCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
  factory $UpdateCollateralCopyWith(
          UpdateCollateral value, $Res Function(UpdateCollateral) _then) =
      _$UpdateCollateralCopyWithImpl;
  @useResult
  $Res call({String positionId, bool isAdd, String collateral});
}

/// @nodoc
class _$UpdateCollateralCopyWithImpl<$Res>
    implements $UpdateCollateralCopyWith<$Res> {
  _$UpdateCollateralCopyWithImpl(this._self, this._then);

  final UpdateCollateral _self;
  final $Res Function(UpdateCollateral) _then;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
    Object? isAdd = null,
    Object? collateral = null,
  }) {
    return _then(UpdateCollateral(
      null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
      null == isAdd
          ? _self.isAdd
          : isAdd // ignore: cast_nullable_to_non_nullable
              as bool,
      null == collateral
          ? _self.collateral
          : collateral // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SubmitCollateral implements ActivePositionEvent {
  const SubmitCollateral(this.positionId, this.isAdd);

  final String positionId;
  final bool isAdd;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitCollateralCopyWith<SubmitCollateral> get copyWith =>
      _$SubmitCollateralCopyWithImpl<SubmitCollateral>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitCollateral &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId) &&
            (identical(other.isAdd, isAdd) || other.isAdd == isAdd));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionId, isAdd);

  @override
  String toString() {
    return 'ActivePositionEvent.submitCollateral(positionId: $positionId, isAdd: $isAdd)';
  }
}

/// @nodoc
abstract mixin class $SubmitCollateralCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
  factory $SubmitCollateralCopyWith(
          SubmitCollateral value, $Res Function(SubmitCollateral) _then) =
      _$SubmitCollateralCopyWithImpl;
  @useResult
  $Res call({String positionId, bool isAdd});
}

/// @nodoc
class _$SubmitCollateralCopyWithImpl<$Res>
    implements $SubmitCollateralCopyWith<$Res> {
  _$SubmitCollateralCopyWithImpl(this._self, this._then);

  final SubmitCollateral _self;
  final $Res Function(SubmitCollateral) _then;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
    Object? isAdd = null,
  }) {
    return _then(SubmitCollateral(
      null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
      null == isAdd
          ? _self.isAdd
          : isAdd // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class UpdatePairPrice implements ActivePositionEvent {
  const UpdatePairPrice(final List<PairListItem> pairs) : _pairs = pairs;

  final List<PairListItem> _pairs;
  List<PairListItem> get pairs {
    if (_pairs is EqualUnmodifiableListView) return _pairs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pairs);
  }

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdatePairPriceCopyWith<UpdatePairPrice> get copyWith =>
      _$UpdatePairPriceCopyWithImpl<UpdatePairPrice>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdatePairPrice &&
            const DeepCollectionEquality().equals(other._pairs, _pairs));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_pairs));

  @override
  String toString() {
    return 'ActivePositionEvent.updatePairPrice(pairs: $pairs)';
  }
}

/// @nodoc
abstract mixin class $UpdatePairPriceCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
  factory $UpdatePairPriceCopyWith(
          UpdatePairPrice value, $Res Function(UpdatePairPrice) _then) =
      _$UpdatePairPriceCopyWithImpl;
  @useResult
  $Res call({List<PairListItem> pairs});
}

/// @nodoc
class _$UpdatePairPriceCopyWithImpl<$Res>
    implements $UpdatePairPriceCopyWith<$Res> {
  _$UpdatePairPriceCopyWithImpl(this._self, this._then);

  final UpdatePairPrice _self;
  final $Res Function(UpdatePairPrice) _then;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairs = null,
  }) {
    return _then(UpdatePairPrice(
      null == pairs
          ? _self._pairs
          : pairs // ignore: cast_nullable_to_non_nullable
              as List<PairListItem>,
    ));
  }
}

/// @nodoc

class UpdatePositions implements ActivePositionEvent {
  const UpdatePositions(final List<PositionItem> positions)
      : _positions = positions;

  final List<PositionItem> _positions;
  List<PositionItem> get positions {
    if (_positions is EqualUnmodifiableListView) return _positions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_positions);
  }

  /// Create a copy of ActivePositionEvent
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
                .equals(other._positions, _positions));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_positions));

  @override
  String toString() {
    return 'ActivePositionEvent.updatePositions(positions: $positions)';
  }
}

/// @nodoc
abstract mixin class $UpdatePositionsCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
  factory $UpdatePositionsCopyWith(
          UpdatePositions value, $Res Function(UpdatePositions) _then) =
      _$UpdatePositionsCopyWithImpl;
  @useResult
  $Res call({List<PositionItem> positions});
}

/// @nodoc
class _$UpdatePositionsCopyWithImpl<$Res>
    implements $UpdatePositionsCopyWith<$Res> {
  _$UpdatePositionsCopyWithImpl(this._self, this._then);

  final UpdatePositions _self;
  final $Res Function(UpdatePositions) _then;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positions = null,
  }) {
    return _then(UpdatePositions(
      null == positions
          ? _self._positions
          : positions // ignore: cast_nullable_to_non_nullable
              as List<PositionItem>,
    ));
  }
}

/// @nodoc

class UpdateSinglePosition implements ActivePositionEvent {
  const UpdateSinglePosition(this.position);

  final PositionItem position;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateSinglePositionCopyWith<UpdateSinglePosition> get copyWith =>
      _$UpdateSinglePositionCopyWithImpl<UpdateSinglePosition>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateSinglePosition &&
            (identical(other.position, position) ||
                other.position == position));
  }

  @override
  int get hashCode => Object.hash(runtimeType, position);

  @override
  String toString() {
    return 'ActivePositionEvent.updateSinglePosition(position: $position)';
  }
}

/// @nodoc
abstract mixin class $UpdateSinglePositionCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
  factory $UpdateSinglePositionCopyWith(UpdateSinglePosition value,
          $Res Function(UpdateSinglePosition) _then) =
      _$UpdateSinglePositionCopyWithImpl;
  @useResult
  $Res call({PositionItem position});

  $PositionItemCopyWith<$Res> get position;
}

/// @nodoc
class _$UpdateSinglePositionCopyWithImpl<$Res>
    implements $UpdateSinglePositionCopyWith<$Res> {
  _$UpdateSinglePositionCopyWithImpl(this._self, this._then);

  final UpdateSinglePosition _self;
  final $Res Function(UpdateSinglePosition) _then;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? position = null,
  }) {
    return _then(UpdateSinglePosition(
      null == position
          ? _self.position
          : position // ignore: cast_nullable_to_non_nullable
              as PositionItem,
    ));
  }

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PositionItemCopyWith<$Res> get position {
    return $PositionItemCopyWith<$Res>(_self.position, (value) {
      return _then(_self.copyWith(position: value));
    });
  }
}

/// @nodoc

class ResetTpsl implements ActivePositionEvent {
  const ResetTpsl(this.positionId);

  final String positionId;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ResetTpslCopyWith<ResetTpsl> get copyWith =>
      _$ResetTpslCopyWithImpl<ResetTpsl>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ResetTpsl &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionId);

  @override
  String toString() {
    return 'ActivePositionEvent.resetTpsl(positionId: $positionId)';
  }
}

/// @nodoc
abstract mixin class $ResetTpslCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
  factory $ResetTpslCopyWith(ResetTpsl value, $Res Function(ResetTpsl) _then) =
      _$ResetTpslCopyWithImpl;
  @useResult
  $Res call({String positionId});
}

/// @nodoc
class _$ResetTpslCopyWithImpl<$Res> implements $ResetTpslCopyWith<$Res> {
  _$ResetTpslCopyWithImpl(this._self, this._then);

  final ResetTpsl _self;
  final $Res Function(ResetTpsl) _then;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
  }) {
    return _then(ResetTpsl(
      null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateTargetPositionSize implements ActivePositionEvent {
  const UpdateTargetPositionSize(this.positionId, this.targetPositionSize);

  final String positionId;
  final String targetPositionSize;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateTargetPositionSizeCopyWith<UpdateTargetPositionSize> get copyWith =>
      _$UpdateTargetPositionSizeCopyWithImpl<UpdateTargetPositionSize>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateTargetPositionSize &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId) &&
            (identical(other.targetPositionSize, targetPositionSize) ||
                other.targetPositionSize == targetPositionSize));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionId, targetPositionSize);

  @override
  String toString() {
    return 'ActivePositionEvent.updateTargetPositionSize(positionId: $positionId, targetPositionSize: $targetPositionSize)';
  }
}

/// @nodoc
abstract mixin class $UpdateTargetPositionSizeCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
  factory $UpdateTargetPositionSizeCopyWith(UpdateTargetPositionSize value,
          $Res Function(UpdateTargetPositionSize) _then) =
      _$UpdateTargetPositionSizeCopyWithImpl;
  @useResult
  $Res call({String positionId, String targetPositionSize});
}

/// @nodoc
class _$UpdateTargetPositionSizeCopyWithImpl<$Res>
    implements $UpdateTargetPositionSizeCopyWith<$Res> {
  _$UpdateTargetPositionSizeCopyWithImpl(this._self, this._then);

  final UpdateTargetPositionSize _self;
  final $Res Function(UpdateTargetPositionSize) _then;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
    Object? targetPositionSize = null,
  }) {
    return _then(UpdateTargetPositionSize(
      null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
      null == targetPositionSize
          ? _self.targetPositionSize
          : targetPositionSize // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateTargetPositionSizeByPercentage implements ActivePositionEvent {
  const UpdateTargetPositionSizeByPercentage(this.positionId, this.percentage);

  final String positionId;
  final String percentage;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateTargetPositionSizeByPercentageCopyWith<
          UpdateTargetPositionSizeByPercentage>
      get copyWith => _$UpdateTargetPositionSizeByPercentageCopyWithImpl<
          UpdateTargetPositionSizeByPercentage>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateTargetPositionSizeByPercentage &&
            (identical(other.positionId, positionId) ||
                other.positionId == positionId) &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionId, percentage);

  @override
  String toString() {
    return 'ActivePositionEvent.updateTargetPositionSizeByPercentage(positionId: $positionId, percentage: $percentage)';
  }
}

/// @nodoc
abstract mixin class $UpdateTargetPositionSizeByPercentageCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
  factory $UpdateTargetPositionSizeByPercentageCopyWith(
          UpdateTargetPositionSizeByPercentage value,
          $Res Function(UpdateTargetPositionSizeByPercentage) _then) =
      _$UpdateTargetPositionSizeByPercentageCopyWithImpl;
  @useResult
  $Res call({String positionId, String percentage});
}

/// @nodoc
class _$UpdateTargetPositionSizeByPercentageCopyWithImpl<$Res>
    implements $UpdateTargetPositionSizeByPercentageCopyWith<$Res> {
  _$UpdateTargetPositionSizeByPercentageCopyWithImpl(this._self, this._then);

  final UpdateTargetPositionSizeByPercentage _self;
  final $Res Function(UpdateTargetPositionSizeByPercentage) _then;

  /// Create a copy of ActivePositionEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
    Object? percentage = null,
  }) {
    return _then(UpdateTargetPositionSizeByPercentage(
      null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
      null == percentage
          ? _self.percentage
          : percentage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateCrossEquity implements ActivePositionEvent {
  const UpdateCrossEquity(final Map<String, CrossEquityItem> crossEquity)
      : _crossEquity = crossEquity;

  final Map<String, CrossEquityItem> _crossEquity;
  Map<String, CrossEquityItem> get crossEquity {
    if (_crossEquity is EqualUnmodifiableMapView) return _crossEquity;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_crossEquity);
  }

  /// Create a copy of ActivePositionEvent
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
    return 'ActivePositionEvent.updateCrossEquity(crossEquity: $crossEquity)';
  }
}

/// @nodoc
abstract mixin class $UpdateCrossEquityCopyWith<$Res>
    implements $ActivePositionEventCopyWith<$Res> {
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

  /// Create a copy of ActivePositionEvent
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

// dart format on
