// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'open_order_detail_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OpenOrderDetailEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is OpenOrderDetailEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OpenOrderDetailEvent()';
  }
}

/// @nodoc
class $OpenOrderDetailEventCopyWith<$Res> {
  $OpenOrderDetailEventCopyWith(
      OpenOrderDetailEvent _, $Res Function(OpenOrderDetailEvent) __);
}

/// Adds pattern-matching-related methods to [OpenOrderDetailEvent].
extension OpenOrderDetailEventPatterns on OpenOrderDetailEvent {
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
    TResult Function(UpdatePrice value)? updatePrice,
    TResult Function(UpdateTpSlType value)? updateTpSlType,
    TResult Function(UpdateTakeProfit value)? updateTakeProfit,
    TResult Function(UpdateStopLoss value)? updateStopLoss,
    TResult Function(Clear value)? clear,
    TResult Function(SubmitTpSl value)? submitTpSl,
    TResult Function(CloseOpenOrder value)? closeOpenOrder,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case UpdateTicker() when updateTicker != null:
        return updateTicker(_that);
      case UpdatePrice() when updatePrice != null:
        return updatePrice(_that);
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that);
      case Clear() when clear != null:
        return clear(_that);
      case SubmitTpSl() when submitTpSl != null:
        return submitTpSl(_that);
      case CloseOpenOrder() when closeOpenOrder != null:
        return closeOpenOrder(_that);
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
    required TResult Function(UpdatePrice value) updatePrice,
    required TResult Function(UpdateTpSlType value) updateTpSlType,
    required TResult Function(UpdateTakeProfit value) updateTakeProfit,
    required TResult Function(UpdateStopLoss value) updateStopLoss,
    required TResult Function(Clear value) clear,
    required TResult Function(SubmitTpSl value) submitTpSl,
    required TResult Function(CloseOpenOrder value) closeOpenOrder,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that);
      case UpdateTicker():
        return updateTicker(_that);
      case UpdatePrice():
        return updatePrice(_that);
      case UpdateTpSlType():
        return updateTpSlType(_that);
      case UpdateTakeProfit():
        return updateTakeProfit(_that);
      case UpdateStopLoss():
        return updateStopLoss(_that);
      case Clear():
        return clear(_that);
      case SubmitTpSl():
        return submitTpSl(_that);
      case CloseOpenOrder():
        return closeOpenOrder(_that);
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
    TResult? Function(UpdatePrice value)? updatePrice,
    TResult? Function(UpdateTpSlType value)? updateTpSlType,
    TResult? Function(UpdateTakeProfit value)? updateTakeProfit,
    TResult? Function(UpdateStopLoss value)? updateStopLoss,
    TResult? Function(Clear value)? clear,
    TResult? Function(SubmitTpSl value)? submitTpSl,
    TResult? Function(CloseOpenOrder value)? closeOpenOrder,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that);
      case UpdateTicker() when updateTicker != null:
        return updateTicker(_that);
      case UpdatePrice() when updatePrice != null:
        return updatePrice(_that);
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that);
      case Clear() when clear != null:
        return clear(_that);
      case SubmitTpSl() when submitTpSl != null:
        return submitTpSl(_that);
      case CloseOpenOrder() when closeOpenOrder != null:
        return closeOpenOrder(_that);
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
    TResult Function(String openOrderId)? initialize,
    TResult Function(SingleTicker singleTicker)? updateTicker,
    TResult Function(String price)? updatePrice,
    TResult Function(TpSlType tpSlType)? updateTpSlType,
    TResult Function(String takeProfit)? updateTakeProfit,
    TResult Function(String stopLoss)? updateStopLoss,
    TResult Function()? clear,
    TResult Function()? submitTpSl,
    TResult Function()? closeOpenOrder,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.openOrderId);
      case UpdateTicker() when updateTicker != null:
        return updateTicker(_that.singleTicker);
      case UpdatePrice() when updatePrice != null:
        return updatePrice(_that.price);
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that.tpSlType);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that.takeProfit);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that.stopLoss);
      case Clear() when clear != null:
        return clear();
      case SubmitTpSl() when submitTpSl != null:
        return submitTpSl();
      case CloseOpenOrder() when closeOpenOrder != null:
        return closeOpenOrder();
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
    required TResult Function(String openOrderId) initialize,
    required TResult Function(SingleTicker singleTicker) updateTicker,
    required TResult Function(String price) updatePrice,
    required TResult Function(TpSlType tpSlType) updateTpSlType,
    required TResult Function(String takeProfit) updateTakeProfit,
    required TResult Function(String stopLoss) updateStopLoss,
    required TResult Function() clear,
    required TResult Function() submitTpSl,
    required TResult Function() closeOpenOrder,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize():
        return initialize(_that.openOrderId);
      case UpdateTicker():
        return updateTicker(_that.singleTicker);
      case UpdatePrice():
        return updatePrice(_that.price);
      case UpdateTpSlType():
        return updateTpSlType(_that.tpSlType);
      case UpdateTakeProfit():
        return updateTakeProfit(_that.takeProfit);
      case UpdateStopLoss():
        return updateStopLoss(_that.stopLoss);
      case Clear():
        return clear();
      case SubmitTpSl():
        return submitTpSl();
      case CloseOpenOrder():
        return closeOpenOrder();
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
    TResult? Function(String openOrderId)? initialize,
    TResult? Function(SingleTicker singleTicker)? updateTicker,
    TResult? Function(String price)? updatePrice,
    TResult? Function(TpSlType tpSlType)? updateTpSlType,
    TResult? Function(String takeProfit)? updateTakeProfit,
    TResult? Function(String stopLoss)? updateStopLoss,
    TResult? Function()? clear,
    TResult? Function()? submitTpSl,
    TResult? Function()? closeOpenOrder,
  }) {
    final _that = this;
    switch (_that) {
      case Initialize() when initialize != null:
        return initialize(_that.openOrderId);
      case UpdateTicker() when updateTicker != null:
        return updateTicker(_that.singleTicker);
      case UpdatePrice() when updatePrice != null:
        return updatePrice(_that.price);
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that.tpSlType);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that.takeProfit);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that.stopLoss);
      case Clear() when clear != null:
        return clear();
      case SubmitTpSl() when submitTpSl != null:
        return submitTpSl();
      case CloseOpenOrder() when closeOpenOrder != null:
        return closeOpenOrder();
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initialize implements OpenOrderDetailEvent {
  const Initialize(this.openOrderId);

  final String openOrderId;

  /// Create a copy of OpenOrderDetailEvent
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
            (identical(other.openOrderId, openOrderId) ||
                other.openOrderId == openOrderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, openOrderId);

  @override
  String toString() {
    return 'OpenOrderDetailEvent.initialize(openOrderId: $openOrderId)';
  }
}

/// @nodoc
abstract mixin class $InitializeCopyWith<$Res>
    implements $OpenOrderDetailEventCopyWith<$Res> {
  factory $InitializeCopyWith(
          Initialize value, $Res Function(Initialize) _then) =
      _$InitializeCopyWithImpl;
  @useResult
  $Res call({String openOrderId});
}

/// @nodoc
class _$InitializeCopyWithImpl<$Res> implements $InitializeCopyWith<$Res> {
  _$InitializeCopyWithImpl(this._self, this._then);

  final Initialize _self;
  final $Res Function(Initialize) _then;

  /// Create a copy of OpenOrderDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? openOrderId = null,
  }) {
    return _then(Initialize(
      null == openOrderId
          ? _self.openOrderId
          : openOrderId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateTicker implements OpenOrderDetailEvent {
  const UpdateTicker(this.singleTicker);

  final SingleTicker singleTicker;

  /// Create a copy of OpenOrderDetailEvent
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
    return 'OpenOrderDetailEvent.updateTicker(singleTicker: $singleTicker)';
  }
}

/// @nodoc
abstract mixin class $UpdateTickerCopyWith<$Res>
    implements $OpenOrderDetailEventCopyWith<$Res> {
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

  /// Create a copy of OpenOrderDetailEvent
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

  /// Create a copy of OpenOrderDetailEvent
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

class UpdatePrice implements OpenOrderDetailEvent {
  const UpdatePrice(this.price);

  final String price;

  /// Create a copy of OpenOrderDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdatePriceCopyWith<UpdatePrice> get copyWith =>
      _$UpdatePriceCopyWithImpl<UpdatePrice>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdatePrice &&
            (identical(other.price, price) || other.price == price));
  }

  @override
  int get hashCode => Object.hash(runtimeType, price);

  @override
  String toString() {
    return 'OpenOrderDetailEvent.updatePrice(price: $price)';
  }
}

/// @nodoc
abstract mixin class $UpdatePriceCopyWith<$Res>
    implements $OpenOrderDetailEventCopyWith<$Res> {
  factory $UpdatePriceCopyWith(
          UpdatePrice value, $Res Function(UpdatePrice) _then) =
      _$UpdatePriceCopyWithImpl;
  @useResult
  $Res call({String price});
}

/// @nodoc
class _$UpdatePriceCopyWithImpl<$Res> implements $UpdatePriceCopyWith<$Res> {
  _$UpdatePriceCopyWithImpl(this._self, this._then);

  final UpdatePrice _self;
  final $Res Function(UpdatePrice) _then;

  /// Create a copy of OpenOrderDetailEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? price = null,
  }) {
    return _then(UpdatePrice(
      null == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateTpSlType implements OpenOrderDetailEvent {
  const UpdateTpSlType(this.tpSlType);

  final TpSlType tpSlType;

  /// Create a copy of OpenOrderDetailEvent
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
    return 'OpenOrderDetailEvent.updateTpSlType(tpSlType: $tpSlType)';
  }
}

/// @nodoc
abstract mixin class $UpdateTpSlTypeCopyWith<$Res>
    implements $OpenOrderDetailEventCopyWith<$Res> {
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

  /// Create a copy of OpenOrderDetailEvent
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

class UpdateTakeProfit implements OpenOrderDetailEvent {
  const UpdateTakeProfit(this.takeProfit);

  final String takeProfit;

  /// Create a copy of OpenOrderDetailEvent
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
    return 'OpenOrderDetailEvent.updateTakeProfit(takeProfit: $takeProfit)';
  }
}

/// @nodoc
abstract mixin class $UpdateTakeProfitCopyWith<$Res>
    implements $OpenOrderDetailEventCopyWith<$Res> {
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

  /// Create a copy of OpenOrderDetailEvent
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

class UpdateStopLoss implements OpenOrderDetailEvent {
  const UpdateStopLoss(this.stopLoss);

  final String stopLoss;

  /// Create a copy of OpenOrderDetailEvent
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
    return 'OpenOrderDetailEvent.updateStopLoss(stopLoss: $stopLoss)';
  }
}

/// @nodoc
abstract mixin class $UpdateStopLossCopyWith<$Res>
    implements $OpenOrderDetailEventCopyWith<$Res> {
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

  /// Create a copy of OpenOrderDetailEvent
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

class Clear implements OpenOrderDetailEvent {
  const Clear();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is Clear);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OpenOrderDetailEvent.clear()';
  }
}

/// @nodoc

class SubmitTpSl implements OpenOrderDetailEvent {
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
    return 'OpenOrderDetailEvent.submitTpSl()';
  }
}

/// @nodoc

class CloseOpenOrder implements OpenOrderDetailEvent {
  const CloseOpenOrder();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CloseOpenOrder);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OpenOrderDetailEvent.closeOpenOrder()';
  }
}

// dart format on
