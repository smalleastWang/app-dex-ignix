// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'position_detail_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PositionDetailEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PositionDetailEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PositionDetailEvent()';
  }
}

/// @nodoc
class $PositionDetailEventCopyWith<$Res> {
  $PositionDetailEventCopyWith(
      PositionDetailEvent _, $Res Function(PositionDetailEvent) __);
}

/// Adds pattern-matching-related methods to [PositionDetailEvent].
extension PositionDetailEventPatterns on PositionDetailEvent {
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
    TResult Function(UpdateTpSlType value)? updateTpSlType,
    TResult Function(UpdateTakeProfit value)? updateTakeProfit,
    TResult Function(UpdateStopLoss value)? updateStopLoss,
    TResult Function(ClearTpSl value)? clearTpSl,
    TResult Function(SubmitTpSl value)? submitTpSl,
    TResult Function(UpdateCollateral value)? updateCollateral,
    TResult Function(SubmitCollateral value)? submitCollateral,
    TResult Function(Reverse value)? reverse,
    TResult Function(ClosePosition value)? closePosition,
    TResult Function(DisableShowOrderConfirm value)? disableShowOrderConfirm,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case UpdateTicker() when updateTicker != null:
        return updateTicker(_that);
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
      case Reverse() when reverse != null:
        return reverse(_that);
      case ClosePosition() when closePosition != null:
        return closePosition(_that);
      case DisableShowOrderConfirm() when disableShowOrderConfirm != null:
        return disableShowOrderConfirm(_that);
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
    required TResult Function(UpdateTpSlType value) updateTpSlType,
    required TResult Function(UpdateTakeProfit value) updateTakeProfit,
    required TResult Function(UpdateStopLoss value) updateStopLoss,
    required TResult Function(ClearTpSl value) clearTpSl,
    required TResult Function(SubmitTpSl value) submitTpSl,
    required TResult Function(UpdateCollateral value) updateCollateral,
    required TResult Function(SubmitCollateral value) submitCollateral,
    required TResult Function(Reverse value) reverse,
    required TResult Function(ClosePosition value) closePosition,
    required TResult Function(DisableShowOrderConfirm value)
        disableShowOrderConfirm,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that);
      case UpdateTicker():
        return updateTicker(_that);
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
      case Reverse():
        return reverse(_that);
      case ClosePosition():
        return closePosition(_that);
      case DisableShowOrderConfirm():
        return disableShowOrderConfirm(_that);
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
    TResult? Function(UpdateTpSlType value)? updateTpSlType,
    TResult? Function(UpdateTakeProfit value)? updateTakeProfit,
    TResult? Function(UpdateStopLoss value)? updateStopLoss,
    TResult? Function(ClearTpSl value)? clearTpSl,
    TResult? Function(SubmitTpSl value)? submitTpSl,
    TResult? Function(UpdateCollateral value)? updateCollateral,
    TResult? Function(SubmitCollateral value)? submitCollateral,
    TResult? Function(Reverse value)? reverse,
    TResult? Function(ClosePosition value)? closePosition,
    TResult? Function(DisableShowOrderConfirm value)? disableShowOrderConfirm,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case UpdateTicker() when updateTicker != null:
        return updateTicker(_that);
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
      case Reverse() when reverse != null:
        return reverse(_that);
      case ClosePosition() when closePosition != null:
        return closePosition(_that);
      case DisableShowOrderConfirm() when disableShowOrderConfirm != null:
        return disableShowOrderConfirm(_that);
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
    TResult Function(String positionId, PositionItem? newPositionItem)?
        initialize,
    TResult Function(SingleTicker singleTicker)? updateTicker,
    TResult Function(TpSlType tpSlType)? updateTpSlType,
    TResult Function(String takeProfit)? updateTakeProfit,
    TResult Function(String stopLoss)? updateStopLoss,
    TResult Function()? clearTpSl,
    TResult Function()? submitTpSl,
    TResult Function(bool isAdd, String collateral)? updateCollateral,
    TResult Function(bool isAdd)? submitCollateral,
    TResult Function()? reverse,
    TResult Function(String? percentage)? closePosition,
    TResult Function()? disableShowOrderConfirm,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.positionId, _that.newPositionItem);
      case UpdateTicker() when updateTicker != null:
        return updateTicker(_that.singleTicker);
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that.tpSlType);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that.takeProfit);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that.stopLoss);
      case ClearTpSl() when clearTpSl != null:
        return clearTpSl();
      case SubmitTpSl() when submitTpSl != null:
        return submitTpSl();
      case UpdateCollateral() when updateCollateral != null:
        return updateCollateral(_that.isAdd, _that.collateral);
      case SubmitCollateral() when submitCollateral != null:
        return submitCollateral(_that.isAdd);
      case Reverse() when reverse != null:
        return reverse();
      case ClosePosition() when closePosition != null:
        return closePosition(_that.percentage);
      case DisableShowOrderConfirm() when disableShowOrderConfirm != null:
        return disableShowOrderConfirm();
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
    required TResult Function(String positionId, PositionItem? newPositionItem)
        initialize,
    required TResult Function(SingleTicker singleTicker) updateTicker,
    required TResult Function(TpSlType tpSlType) updateTpSlType,
    required TResult Function(String takeProfit) updateTakeProfit,
    required TResult Function(String stopLoss) updateStopLoss,
    required TResult Function() clearTpSl,
    required TResult Function() submitTpSl,
    required TResult Function(bool isAdd, String collateral) updateCollateral,
    required TResult Function(bool isAdd) submitCollateral,
    required TResult Function() reverse,
    required TResult Function(String? percentage) closePosition,
    required TResult Function() disableShowOrderConfirm,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that.positionId, _that.newPositionItem);
      case UpdateTicker():
        return updateTicker(_that.singleTicker);
      case UpdateTpSlType():
        return updateTpSlType(_that.tpSlType);
      case UpdateTakeProfit():
        return updateTakeProfit(_that.takeProfit);
      case UpdateStopLoss():
        return updateStopLoss(_that.stopLoss);
      case ClearTpSl():
        return clearTpSl();
      case SubmitTpSl():
        return submitTpSl();
      case UpdateCollateral():
        return updateCollateral(_that.isAdd, _that.collateral);
      case SubmitCollateral():
        return submitCollateral(_that.isAdd);
      case Reverse():
        return reverse();
      case ClosePosition():
        return closePosition(_that.percentage);
      case DisableShowOrderConfirm():
        return disableShowOrderConfirm();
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
    TResult? Function(String positionId, PositionItem? newPositionItem)?
        initialize,
    TResult? Function(SingleTicker singleTicker)? updateTicker,
    TResult? Function(TpSlType tpSlType)? updateTpSlType,
    TResult? Function(String takeProfit)? updateTakeProfit,
    TResult? Function(String stopLoss)? updateStopLoss,
    TResult? Function()? clearTpSl,
    TResult? Function()? submitTpSl,
    TResult? Function(bool isAdd, String collateral)? updateCollateral,
    TResult? Function(bool isAdd)? submitCollateral,
    TResult? Function()? reverse,
    TResult? Function(String? percentage)? closePosition,
    TResult? Function()? disableShowOrderConfirm,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.positionId, _that.newPositionItem);
      case UpdateTicker() when updateTicker != null:
        return updateTicker(_that.singleTicker);
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that.tpSlType);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that.takeProfit);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that.stopLoss);
      case ClearTpSl() when clearTpSl != null:
        return clearTpSl();
      case SubmitTpSl() when submitTpSl != null:
        return submitTpSl();
      case UpdateCollateral() when updateCollateral != null:
        return updateCollateral(_that.isAdd, _that.collateral);
      case SubmitCollateral() when submitCollateral != null:
        return submitCollateral(_that.isAdd);
      case Reverse() when reverse != null:
        return reverse();
      case ClosePosition() when closePosition != null:
        return closePosition(_that.percentage);
      case DisableShowOrderConfirm() when disableShowOrderConfirm != null:
        return disableShowOrderConfirm();
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initialize implements PositionDetailEvent {
  const Initialize({required this.positionId, this.newPositionItem});

  final String positionId;
  final PositionItem? newPositionItem;

  /// Create a copy of PositionDetailEvent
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
            (identical(other.positionId, positionId) ||
                other.positionId == positionId) &&
            (identical(other.newPositionItem, newPositionItem) ||
                other.newPositionItem == newPositionItem));
  }

  @override
  int get hashCode => Object.hash(runtimeType, positionId, newPositionItem);

  @override
  String toString() {
    return 'PositionDetailEvent.initialize(positionId: $positionId, newPositionItem: $newPositionItem)';
  }
}

/// @nodoc
abstract mixin class $InitializeCopyWith<$Res>
    implements $PositionDetailEventCopyWith<$Res> {
  factory $InitializeCopyWith(
          Initialize value, $Res Function(Initialize) _then) =
      _$InitializeCopyWithImpl;
  @useResult
  $Res call({String positionId, PositionItem? newPositionItem});

  $PositionItemCopyWith<$Res>? get newPositionItem;
}

/// @nodoc
class _$InitializeCopyWithImpl<$Res> implements $InitializeCopyWith<$Res> {
  _$InitializeCopyWithImpl(this._self, this._then);

  final Initialize _self;
  final $Res Function(Initialize) _then;

  /// Create a copy of PositionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? positionId = null,
    Object? newPositionItem = freezed,
  }) {
    return _then(Initialize(
      positionId: null == positionId
          ? _self.positionId
          : positionId // ignore: cast_nullable_to_non_nullable
              as String,
      newPositionItem: freezed == newPositionItem
          ? _self.newPositionItem
          : newPositionItem // ignore: cast_nullable_to_non_nullable
              as PositionItem?,
    ));
  }

  /// Create a copy of PositionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PositionItemCopyWith<$Res>? get newPositionItem {
    if (_self.newPositionItem == null) {
      return null;
    }

    return $PositionItemCopyWith<$Res>(_self.newPositionItem!, (value) {
      return _then(_self.copyWith(newPositionItem: value));
    });
  }
}

/// @nodoc

class UpdateTicker implements PositionDetailEvent {
  const UpdateTicker(this.singleTicker);

  final SingleTicker singleTicker;

  /// Create a copy of PositionDetailEvent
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
            (identical(other.singleTicker, singleTicker) ||
                other.singleTicker == singleTicker));
  }

  @override
  int get hashCode => Object.hash(runtimeType, singleTicker);

  @override
  String toString() {
    return 'PositionDetailEvent.updateTicker(singleTicker: $singleTicker)';
  }
}

/// @nodoc
abstract mixin class $UpdateTickerCopyWith<$Res>
    implements $PositionDetailEventCopyWith<$Res> {
  factory $UpdateTickerCopyWith(
          UpdateTicker value, $Res Function(UpdateTicker) _then) =
      _$UpdateTickerCopyWithImpl;
  @useResult
  $Res call({SingleTicker singleTicker});

  $SingleTickerCopyWith<$Res> get singleTicker;
}

/// @nodoc
class _$UpdateTickerCopyWithImpl<$Res> implements $UpdateTickerCopyWith<$Res> {
  _$UpdateTickerCopyWithImpl(this._self, this._then);

  final UpdateTicker _self;
  final $Res Function(UpdateTicker) _then;

  /// Create a copy of PositionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? singleTicker = null,
  }) {
    return _then(UpdateTicker(
      null == singleTicker
          ? _self.singleTicker
          : singleTicker // ignore: cast_nullable_to_non_nullable
              as SingleTicker,
    ));
  }

  /// Create a copy of PositionDetailEvent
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

class UpdateTpSlType implements PositionDetailEvent {
  const UpdateTpSlType(this.tpSlType);

  final TpSlType tpSlType;

  /// Create a copy of PositionDetailEvent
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
            (identical(other.tpSlType, tpSlType) ||
                other.tpSlType == tpSlType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, tpSlType);

  @override
  String toString() {
    return 'PositionDetailEvent.updateTpSlType(tpSlType: $tpSlType)';
  }
}

/// @nodoc
abstract mixin class $UpdateTpSlTypeCopyWith<$Res>
    implements $PositionDetailEventCopyWith<$Res> {
  factory $UpdateTpSlTypeCopyWith(
          UpdateTpSlType value, $Res Function(UpdateTpSlType) _then) =
      _$UpdateTpSlTypeCopyWithImpl;
  @useResult
  $Res call({TpSlType tpSlType});
}

/// @nodoc
class _$UpdateTpSlTypeCopyWithImpl<$Res>
    implements $UpdateTpSlTypeCopyWith<$Res> {
  _$UpdateTpSlTypeCopyWithImpl(this._self, this._then);

  final UpdateTpSlType _self;
  final $Res Function(UpdateTpSlType) _then;

  /// Create a copy of PositionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? tpSlType = null,
  }) {
    return _then(UpdateTpSlType(
      null == tpSlType
          ? _self.tpSlType
          : tpSlType // ignore: cast_nullable_to_non_nullable
              as TpSlType,
    ));
  }
}

/// @nodoc

class UpdateTakeProfit implements PositionDetailEvent {
  const UpdateTakeProfit(this.takeProfit);

  final String takeProfit;

  /// Create a copy of PositionDetailEvent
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
    return 'PositionDetailEvent.updateTakeProfit(takeProfit: $takeProfit)';
  }
}

/// @nodoc
abstract mixin class $UpdateTakeProfitCopyWith<$Res>
    implements $PositionDetailEventCopyWith<$Res> {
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

  /// Create a copy of PositionDetailEvent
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

class UpdateStopLoss implements PositionDetailEvent {
  const UpdateStopLoss(this.stopLoss);

  final String stopLoss;

  /// Create a copy of PositionDetailEvent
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
    return 'PositionDetailEvent.updateStopLoss(stopLoss: $stopLoss)';
  }
}

/// @nodoc
abstract mixin class $UpdateStopLossCopyWith<$Res>
    implements $PositionDetailEventCopyWith<$Res> {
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

  /// Create a copy of PositionDetailEvent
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

class ClearTpSl implements PositionDetailEvent {
  const ClearTpSl();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearTpSl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PositionDetailEvent.clearTpSl()';
  }
}

/// @nodoc

class SubmitTpSl implements PositionDetailEvent {
  const SubmitTpSl();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SubmitTpSl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PositionDetailEvent.submitTpSl()';
  }
}

/// @nodoc

class UpdateCollateral implements PositionDetailEvent {
  const UpdateCollateral(this.isAdd, this.collateral);

  final bool isAdd;
  final String collateral;

  /// Create a copy of PositionDetailEvent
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
            (identical(other.isAdd, isAdd) || other.isAdd == isAdd) &&
            (identical(other.collateral, collateral) ||
                other.collateral == collateral));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isAdd, collateral);

  @override
  String toString() {
    return 'PositionDetailEvent.updateCollateral(isAdd: $isAdd, collateral: $collateral)';
  }
}

/// @nodoc
abstract mixin class $UpdateCollateralCopyWith<$Res>
    implements $PositionDetailEventCopyWith<$Res> {
  factory $UpdateCollateralCopyWith(
          UpdateCollateral value, $Res Function(UpdateCollateral) _then) =
      _$UpdateCollateralCopyWithImpl;
  @useResult
  $Res call({bool isAdd, String collateral});
}

/// @nodoc
class _$UpdateCollateralCopyWithImpl<$Res>
    implements $UpdateCollateralCopyWith<$Res> {
  _$UpdateCollateralCopyWithImpl(this._self, this._then);

  final UpdateCollateral _self;
  final $Res Function(UpdateCollateral) _then;

  /// Create a copy of PositionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isAdd = null,
    Object? collateral = null,
  }) {
    return _then(UpdateCollateral(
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

class SubmitCollateral implements PositionDetailEvent {
  const SubmitCollateral(this.isAdd);

  final bool isAdd;

  /// Create a copy of PositionDetailEvent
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
            (identical(other.isAdd, isAdd) || other.isAdd == isAdd));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isAdd);

  @override
  String toString() {
    return 'PositionDetailEvent.submitCollateral(isAdd: $isAdd)';
  }
}

/// @nodoc
abstract mixin class $SubmitCollateralCopyWith<$Res>
    implements $PositionDetailEventCopyWith<$Res> {
  factory $SubmitCollateralCopyWith(
          SubmitCollateral value, $Res Function(SubmitCollateral) _then) =
      _$SubmitCollateralCopyWithImpl;
  @useResult
  $Res call({bool isAdd});
}

/// @nodoc
class _$SubmitCollateralCopyWithImpl<$Res>
    implements $SubmitCollateralCopyWith<$Res> {
  _$SubmitCollateralCopyWithImpl(this._self, this._then);

  final SubmitCollateral _self;
  final $Res Function(SubmitCollateral) _then;

  /// Create a copy of PositionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isAdd = null,
  }) {
    return _then(SubmitCollateral(
      null == isAdd
          ? _self.isAdd
          : isAdd // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class Reverse implements PositionDetailEvent {
  const Reverse();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Reverse);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PositionDetailEvent.reverse()';
  }
}

/// @nodoc

class ClosePosition implements PositionDetailEvent {
  const ClosePosition(this.percentage);

  final String? percentage;

  /// Create a copy of PositionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClosePositionCopyWith<ClosePosition> get copyWith =>
      _$ClosePositionCopyWithImpl<ClosePosition>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClosePosition &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, percentage);

  @override
  String toString() {
    return 'PositionDetailEvent.closePosition(percentage: $percentage)';
  }
}

/// @nodoc
abstract mixin class $ClosePositionCopyWith<$Res>
    implements $PositionDetailEventCopyWith<$Res> {
  factory $ClosePositionCopyWith(
          ClosePosition value, $Res Function(ClosePosition) _then) =
      _$ClosePositionCopyWithImpl;
  @useResult
  $Res call({String? percentage});
}

/// @nodoc
class _$ClosePositionCopyWithImpl<$Res>
    implements $ClosePositionCopyWith<$Res> {
  _$ClosePositionCopyWithImpl(this._self, this._then);

  final ClosePosition _self;
  final $Res Function(ClosePosition) _then;

  /// Create a copy of PositionDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? percentage = freezed,
  }) {
    return _then(ClosePosition(
      freezed == percentage
          ? _self.percentage
          : percentage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class DisableShowOrderConfirm implements PositionDetailEvent {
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
    return 'PositionDetailEvent.disableShowOrderConfirm()';
  }
}

// dart format on
