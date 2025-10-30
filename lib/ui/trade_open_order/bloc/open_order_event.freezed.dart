// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'open_order_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OpenOrderEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is OpenOrderEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OpenOrderEvent()';
  }
}

/// @nodoc
class $OpenOrderEventCopyWith<$Res> {
  $OpenOrderEventCopyWith(OpenOrderEvent _, $Res Function(OpenOrderEvent) __);
}

/// Adds pattern-matching-related methods to [OpenOrderEvent].
extension OpenOrderEventPatterns on OpenOrderEvent {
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
    TResult Function(UpdateOpenOrders value)? updateOpenOrders,
    TResult Function(UpdatePairPrice value)? updatePairPrice,
    TResult Function(Cancel value)? cancel,
    TResult Function(UpdatePrice value)? updatePrice,
    TResult Function(UpdateTpSlType value)? updateTpSlType,
    TResult Function(UpdateTakeProfit value)? updateTakeProfit,
    TResult Function(UpdateStopLoss value)? updateStopLoss,
    TResult Function(Clear value)? clear,
    TResult Function(SubmitTpSl value)? submitTpSl,
    TResult Function(SubmitAdjustPrice value)? submitAdjustPrice,
    TResult Function(CloseOpenOrder value)? closeOpenOrder,
    TResult Function(ResetTpsl value)? resetTpsl,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case UpdateOpenOrders() when updateOpenOrders != null:
        return updateOpenOrders(_that);
      case UpdatePairPrice() when updatePairPrice != null:
        return updatePairPrice(_that);
      case Cancel() when cancel != null:
        return cancel(_that);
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
      case SubmitAdjustPrice() when submitAdjustPrice != null:
        return submitAdjustPrice(_that);
      case CloseOpenOrder() when closeOpenOrder != null:
        return closeOpenOrder(_that);
      case ResetTpsl() when resetTpsl != null:
        return resetTpsl(_that);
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
    required TResult Function(UpdateOpenOrders value) updateOpenOrders,
    required TResult Function(UpdatePairPrice value) updatePairPrice,
    required TResult Function(Cancel value) cancel,
    required TResult Function(UpdatePrice value) updatePrice,
    required TResult Function(UpdateTpSlType value) updateTpSlType,
    required TResult Function(UpdateTakeProfit value) updateTakeProfit,
    required TResult Function(UpdateStopLoss value) updateStopLoss,
    required TResult Function(Clear value) clear,
    required TResult Function(SubmitTpSl value) submitTpSl,
    required TResult Function(SubmitAdjustPrice value) submitAdjustPrice,
    required TResult Function(CloseOpenOrder value) closeOpenOrder,
    required TResult Function(ResetTpsl value) resetTpsl,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial(_that);
      case UpdateOpenOrders():
        return updateOpenOrders(_that);
      case UpdatePairPrice():
        return updatePairPrice(_that);
      case Cancel():
        return cancel(_that);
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
      case SubmitAdjustPrice():
        return submitAdjustPrice(_that);
      case CloseOpenOrder():
        return closeOpenOrder(_that);
      case ResetTpsl():
        return resetTpsl(_that);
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
    TResult? Function(UpdateOpenOrders value)? updateOpenOrders,
    TResult? Function(UpdatePairPrice value)? updatePairPrice,
    TResult? Function(Cancel value)? cancel,
    TResult? Function(UpdatePrice value)? updatePrice,
    TResult? Function(UpdateTpSlType value)? updateTpSlType,
    TResult? Function(UpdateTakeProfit value)? updateTakeProfit,
    TResult? Function(UpdateStopLoss value)? updateStopLoss,
    TResult? Function(Clear value)? clear,
    TResult? Function(SubmitTpSl value)? submitTpSl,
    TResult? Function(SubmitAdjustPrice value)? submitAdjustPrice,
    TResult? Function(CloseOpenOrder value)? closeOpenOrder,
    TResult? Function(ResetTpsl value)? resetTpsl,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case UpdateOpenOrders() when updateOpenOrders != null:
        return updateOpenOrders(_that);
      case UpdatePairPrice() when updatePairPrice != null:
        return updatePairPrice(_that);
      case Cancel() when cancel != null:
        return cancel(_that);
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
      case SubmitAdjustPrice() when submitAdjustPrice != null:
        return submitAdjustPrice(_that);
      case CloseOpenOrder() when closeOpenOrder != null:
        return closeOpenOrder(_that);
      case ResetTpsl() when resetTpsl != null:
        return resetTpsl(_that);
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
    TResult Function(List<OpenOrderItem> items)? updateOpenOrders,
    TResult Function(List<PairListItem> pairs)? updatePairPrice,
    TResult Function(String pairId, String orderId, int poolId)? cancel,
    TResult Function(String openOrderId, String price)? updatePrice,
    TResult Function(String openOrderId, TpSlType tpSlType)? updateTpSlType,
    TResult Function(String openOrderId, String takeProfit)? updateTakeProfit,
    TResult Function(String openOrderId, String stopLoss)? updateStopLoss,
    TResult Function(String openOrderId)? clear,
    TResult Function(String openOrderId)? submitTpSl,
    TResult Function(String openOrderId)? submitAdjustPrice,
    TResult Function(String openOrderId)? closeOpenOrder,
    TResult Function(String openOrderId)? resetTpsl,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case UpdateOpenOrders() when updateOpenOrders != null:
        return updateOpenOrders(_that.items);
      case UpdatePairPrice() when updatePairPrice != null:
        return updatePairPrice(_that.pairs);
      case Cancel() when cancel != null:
        return cancel(_that.pairId, _that.orderId, _that.poolId);
      case UpdatePrice() when updatePrice != null:
        return updatePrice(_that.openOrderId, _that.price);
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that.openOrderId, _that.tpSlType);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that.openOrderId, _that.takeProfit);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that.openOrderId, _that.stopLoss);
      case Clear() when clear != null:
        return clear(_that.openOrderId);
      case SubmitTpSl() when submitTpSl != null:
        return submitTpSl(_that.openOrderId);
      case SubmitAdjustPrice() when submitAdjustPrice != null:
        return submitAdjustPrice(_that.openOrderId);
      case CloseOpenOrder() when closeOpenOrder != null:
        return closeOpenOrder(_that.openOrderId);
      case ResetTpsl() when resetTpsl != null:
        return resetTpsl(_that.openOrderId);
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
    required TResult Function(List<OpenOrderItem> items) updateOpenOrders,
    required TResult Function(List<PairListItem> pairs) updatePairPrice,
    required TResult Function(String pairId, String orderId, int poolId) cancel,
    required TResult Function(String openOrderId, String price) updatePrice,
    required TResult Function(String openOrderId, TpSlType tpSlType)
        updateTpSlType,
    required TResult Function(String openOrderId, String takeProfit)
        updateTakeProfit,
    required TResult Function(String openOrderId, String stopLoss)
        updateStopLoss,
    required TResult Function(String openOrderId) clear,
    required TResult Function(String openOrderId) submitTpSl,
    required TResult Function(String openOrderId) submitAdjustPrice,
    required TResult Function(String openOrderId) closeOpenOrder,
    required TResult Function(String openOrderId) resetTpsl,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial();
      case UpdateOpenOrders():
        return updateOpenOrders(_that.items);
      case UpdatePairPrice():
        return updatePairPrice(_that.pairs);
      case Cancel():
        return cancel(_that.pairId, _that.orderId, _that.poolId);
      case UpdatePrice():
        return updatePrice(_that.openOrderId, _that.price);
      case UpdateTpSlType():
        return updateTpSlType(_that.openOrderId, _that.tpSlType);
      case UpdateTakeProfit():
        return updateTakeProfit(_that.openOrderId, _that.takeProfit);
      case UpdateStopLoss():
        return updateStopLoss(_that.openOrderId, _that.stopLoss);
      case Clear():
        return clear(_that.openOrderId);
      case SubmitTpSl():
        return submitTpSl(_that.openOrderId);
      case SubmitAdjustPrice():
        return submitAdjustPrice(_that.openOrderId);
      case CloseOpenOrder():
        return closeOpenOrder(_that.openOrderId);
      case ResetTpsl():
        return resetTpsl(_that.openOrderId);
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
    TResult? Function(List<OpenOrderItem> items)? updateOpenOrders,
    TResult? Function(List<PairListItem> pairs)? updatePairPrice,
    TResult? Function(String pairId, String orderId, int poolId)? cancel,
    TResult? Function(String openOrderId, String price)? updatePrice,
    TResult? Function(String openOrderId, TpSlType tpSlType)? updateTpSlType,
    TResult? Function(String openOrderId, String takeProfit)? updateTakeProfit,
    TResult? Function(String openOrderId, String stopLoss)? updateStopLoss,
    TResult? Function(String openOrderId)? clear,
    TResult? Function(String openOrderId)? submitTpSl,
    TResult? Function(String openOrderId)? submitAdjustPrice,
    TResult? Function(String openOrderId)? closeOpenOrder,
    TResult? Function(String openOrderId)? resetTpsl,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial();
      case UpdateOpenOrders() when updateOpenOrders != null:
        return updateOpenOrders(_that.items);
      case UpdatePairPrice() when updatePairPrice != null:
        return updatePairPrice(_that.pairs);
      case Cancel() when cancel != null:
        return cancel(_that.pairId, _that.orderId, _that.poolId);
      case UpdatePrice() when updatePrice != null:
        return updatePrice(_that.openOrderId, _that.price);
      case UpdateTpSlType() when updateTpSlType != null:
        return updateTpSlType(_that.openOrderId, _that.tpSlType);
      case UpdateTakeProfit() when updateTakeProfit != null:
        return updateTakeProfit(_that.openOrderId, _that.takeProfit);
      case UpdateStopLoss() when updateStopLoss != null:
        return updateStopLoss(_that.openOrderId, _that.stopLoss);
      case Clear() when clear != null:
        return clear(_that.openOrderId);
      case SubmitTpSl() when submitTpSl != null:
        return submitTpSl(_that.openOrderId);
      case SubmitAdjustPrice() when submitAdjustPrice != null:
        return submitAdjustPrice(_that.openOrderId);
      case CloseOpenOrder() when closeOpenOrder != null:
        return closeOpenOrder(_that.openOrderId);
      case ResetTpsl() when resetTpsl != null:
        return resetTpsl(_that.openOrderId);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initial implements OpenOrderEvent {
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
    return 'OpenOrderEvent.initial()';
  }
}

/// @nodoc

class UpdateOpenOrders implements OpenOrderEvent {
  const UpdateOpenOrders(final List<OpenOrderItem> items) : _items = items;

  final List<OpenOrderItem> _items;
  List<OpenOrderItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateOpenOrdersCopyWith<UpdateOpenOrders> get copyWith =>
      _$UpdateOpenOrdersCopyWithImpl<UpdateOpenOrders>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateOpenOrders &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'OpenOrderEvent.updateOpenOrders(items: $items)';
  }
}

/// @nodoc
abstract mixin class $UpdateOpenOrdersCopyWith<$Res>
    implements $OpenOrderEventCopyWith<$Res> {
  factory $UpdateOpenOrdersCopyWith(
          UpdateOpenOrders value, $Res Function(UpdateOpenOrders) _then) =
      _$UpdateOpenOrdersCopyWithImpl;
  @useResult
  $Res call({List<OpenOrderItem> items});
}

/// @nodoc
class _$UpdateOpenOrdersCopyWithImpl<$Res>
    implements $UpdateOpenOrdersCopyWith<$Res> {
  _$UpdateOpenOrdersCopyWithImpl(this._self, this._then);

  final UpdateOpenOrders _self;
  final $Res Function(UpdateOpenOrders) _then;

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? items = null,
  }) {
    return _then(UpdateOpenOrders(
      null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<OpenOrderItem>,
    ));
  }
}

/// @nodoc

class UpdatePairPrice implements OpenOrderEvent {
  const UpdatePairPrice(final List<PairListItem> pairs) : _pairs = pairs;

  final List<PairListItem> _pairs;
  List<PairListItem> get pairs {
    if (_pairs is EqualUnmodifiableListView) return _pairs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pairs);
  }

  /// Create a copy of OpenOrderEvent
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
    return 'OpenOrderEvent.updatePairPrice(pairs: $pairs)';
  }
}

/// @nodoc
abstract mixin class $UpdatePairPriceCopyWith<$Res>
    implements $OpenOrderEventCopyWith<$Res> {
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

  /// Create a copy of OpenOrderEvent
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

class Cancel implements OpenOrderEvent {
  const Cancel(this.pairId, this.orderId, this.poolId);

  final String pairId;
  final String orderId;
  final int poolId;

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CancelCopyWith<Cancel> get copyWith =>
      _$CancelCopyWithImpl<Cancel>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Cancel &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.poolId, poolId) || other.poolId == poolId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pairId, orderId, poolId);

  @override
  String toString() {
    return 'OpenOrderEvent.cancel(pairId: $pairId, orderId: $orderId, poolId: $poolId)';
  }
}

/// @nodoc
abstract mixin class $CancelCopyWith<$Res>
    implements $OpenOrderEventCopyWith<$Res> {
  factory $CancelCopyWith(Cancel value, $Res Function(Cancel) _then) =
      _$CancelCopyWithImpl;
  @useResult
  $Res call({String pairId, String orderId, int poolId});
}

/// @nodoc
class _$CancelCopyWithImpl<$Res> implements $CancelCopyWith<$Res> {
  _$CancelCopyWithImpl(this._self, this._then);

  final Cancel _self;
  final $Res Function(Cancel) _then;

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = null,
    Object? orderId = null,
    Object? poolId = null,
  }) {
    return _then(Cancel(
      null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
      null == orderId
          ? _self.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      null == poolId
          ? _self.poolId
          : poolId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class UpdatePrice implements OpenOrderEvent {
  const UpdatePrice(this.openOrderId, this.price);

  final String openOrderId;
  final String price;

  /// Create a copy of OpenOrderEvent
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
            (identical(other.openOrderId, openOrderId) ||
                other.openOrderId == openOrderId) &&
            (identical(other.price, price) || other.price == price));
  }

  @override
  int get hashCode => Object.hash(runtimeType, openOrderId, price);

  @override
  String toString() {
    return 'OpenOrderEvent.updatePrice(openOrderId: $openOrderId, price: $price)';
  }
}

/// @nodoc
abstract mixin class $UpdatePriceCopyWith<$Res>
    implements $OpenOrderEventCopyWith<$Res> {
  factory $UpdatePriceCopyWith(
          UpdatePrice value, $Res Function(UpdatePrice) _then) =
      _$UpdatePriceCopyWithImpl;
  @useResult
  $Res call({String openOrderId, String price});
}

/// @nodoc
class _$UpdatePriceCopyWithImpl<$Res> implements $UpdatePriceCopyWith<$Res> {
  _$UpdatePriceCopyWithImpl(this._self, this._then);

  final UpdatePrice _self;
  final $Res Function(UpdatePrice) _then;

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? openOrderId = null,
    Object? price = null,
  }) {
    return _then(UpdatePrice(
      null == openOrderId
          ? _self.openOrderId
          : openOrderId // ignore: cast_nullable_to_non_nullable
              as String,
      null == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateTpSlType implements OpenOrderEvent {
  const UpdateTpSlType(this.openOrderId, this.tpSlType);

  final String openOrderId;
  final TpSlType tpSlType;

  /// Create a copy of OpenOrderEvent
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
            (identical(other.openOrderId, openOrderId) ||
                other.openOrderId == openOrderId) &&
            (identical(other.tpSlType, tpSlType) ||
                other.tpSlType == tpSlType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, openOrderId, tpSlType);

  @override
  String toString() {
    return 'OpenOrderEvent.updateTpSlType(openOrderId: $openOrderId, tpSlType: $tpSlType)';
  }
}

/// @nodoc
abstract mixin class $UpdateTpSlTypeCopyWith<$Res>
    implements $OpenOrderEventCopyWith<$Res> {
  factory $UpdateTpSlTypeCopyWith(
          UpdateTpSlType value, $Res Function(UpdateTpSlType) _then) =
      _$UpdateTpSlTypeCopyWithImpl;
  @useResult
  $Res call({String openOrderId, TpSlType tpSlType});
}

/// @nodoc
class _$UpdateTpSlTypeCopyWithImpl<$Res>
    implements $UpdateTpSlTypeCopyWith<$Res> {
  _$UpdateTpSlTypeCopyWithImpl(this._self, this._then);

  final UpdateTpSlType _self;
  final $Res Function(UpdateTpSlType) _then;

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? openOrderId = null,
    Object? tpSlType = null,
  }) {
    return _then(UpdateTpSlType(
      null == openOrderId
          ? _self.openOrderId
          : openOrderId // ignore: cast_nullable_to_non_nullable
              as String,
      null == tpSlType
          ? _self.tpSlType
          : tpSlType // ignore: cast_nullable_to_non_nullable
              as TpSlType,
    ));
  }
}

/// @nodoc

class UpdateTakeProfit implements OpenOrderEvent {
  const UpdateTakeProfit(this.openOrderId, this.takeProfit);

  final String openOrderId;
  final String takeProfit;

  /// Create a copy of OpenOrderEvent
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
            (identical(other.openOrderId, openOrderId) ||
                other.openOrderId == openOrderId) &&
            (identical(other.takeProfit, takeProfit) ||
                other.takeProfit == takeProfit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, openOrderId, takeProfit);

  @override
  String toString() {
    return 'OpenOrderEvent.updateTakeProfit(openOrderId: $openOrderId, takeProfit: $takeProfit)';
  }
}

/// @nodoc
abstract mixin class $UpdateTakeProfitCopyWith<$Res>
    implements $OpenOrderEventCopyWith<$Res> {
  factory $UpdateTakeProfitCopyWith(
          UpdateTakeProfit value, $Res Function(UpdateTakeProfit) _then) =
      _$UpdateTakeProfitCopyWithImpl;
  @useResult
  $Res call({String openOrderId, String takeProfit});
}

/// @nodoc
class _$UpdateTakeProfitCopyWithImpl<$Res>
    implements $UpdateTakeProfitCopyWith<$Res> {
  _$UpdateTakeProfitCopyWithImpl(this._self, this._then);

  final UpdateTakeProfit _self;
  final $Res Function(UpdateTakeProfit) _then;

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? openOrderId = null,
    Object? takeProfit = null,
  }) {
    return _then(UpdateTakeProfit(
      null == openOrderId
          ? _self.openOrderId
          : openOrderId // ignore: cast_nullable_to_non_nullable
              as String,
      null == takeProfit
          ? _self.takeProfit
          : takeProfit // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class UpdateStopLoss implements OpenOrderEvent {
  const UpdateStopLoss(this.openOrderId, this.stopLoss);

  final String openOrderId;
  final String stopLoss;

  /// Create a copy of OpenOrderEvent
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
            (identical(other.openOrderId, openOrderId) ||
                other.openOrderId == openOrderId) &&
            (identical(other.stopLoss, stopLoss) ||
                other.stopLoss == stopLoss));
  }

  @override
  int get hashCode => Object.hash(runtimeType, openOrderId, stopLoss);

  @override
  String toString() {
    return 'OpenOrderEvent.updateStopLoss(openOrderId: $openOrderId, stopLoss: $stopLoss)';
  }
}

/// @nodoc
abstract mixin class $UpdateStopLossCopyWith<$Res>
    implements $OpenOrderEventCopyWith<$Res> {
  factory $UpdateStopLossCopyWith(
          UpdateStopLoss value, $Res Function(UpdateStopLoss) _then) =
      _$UpdateStopLossCopyWithImpl;
  @useResult
  $Res call({String openOrderId, String stopLoss});
}

/// @nodoc
class _$UpdateStopLossCopyWithImpl<$Res>
    implements $UpdateStopLossCopyWith<$Res> {
  _$UpdateStopLossCopyWithImpl(this._self, this._then);

  final UpdateStopLoss _self;
  final $Res Function(UpdateStopLoss) _then;

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? openOrderId = null,
    Object? stopLoss = null,
  }) {
    return _then(UpdateStopLoss(
      null == openOrderId
          ? _self.openOrderId
          : openOrderId // ignore: cast_nullable_to_non_nullable
              as String,
      null == stopLoss
          ? _self.stopLoss
          : stopLoss // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class Clear implements OpenOrderEvent {
  const Clear(this.openOrderId);

  final String openOrderId;

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClearCopyWith<Clear> get copyWith =>
      _$ClearCopyWithImpl<Clear>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Clear &&
            (identical(other.openOrderId, openOrderId) ||
                other.openOrderId == openOrderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, openOrderId);

  @override
  String toString() {
    return 'OpenOrderEvent.clear(openOrderId: $openOrderId)';
  }
}

/// @nodoc
abstract mixin class $ClearCopyWith<$Res>
    implements $OpenOrderEventCopyWith<$Res> {
  factory $ClearCopyWith(Clear value, $Res Function(Clear) _then) =
      _$ClearCopyWithImpl;
  @useResult
  $Res call({String openOrderId});
}

/// @nodoc
class _$ClearCopyWithImpl<$Res> implements $ClearCopyWith<$Res> {
  _$ClearCopyWithImpl(this._self, this._then);

  final Clear _self;
  final $Res Function(Clear) _then;

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? openOrderId = null,
  }) {
    return _then(Clear(
      null == openOrderId
          ? _self.openOrderId
          : openOrderId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SubmitTpSl implements OpenOrderEvent {
  const SubmitTpSl(this.openOrderId);

  final String openOrderId;

  /// Create a copy of OpenOrderEvent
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
            (identical(other.openOrderId, openOrderId) ||
                other.openOrderId == openOrderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, openOrderId);

  @override
  String toString() {
    return 'OpenOrderEvent.submitTpSl(openOrderId: $openOrderId)';
  }
}

/// @nodoc
abstract mixin class $SubmitTpSlCopyWith<$Res>
    implements $OpenOrderEventCopyWith<$Res> {
  factory $SubmitTpSlCopyWith(
          SubmitTpSl value, $Res Function(SubmitTpSl) _then) =
      _$SubmitTpSlCopyWithImpl;
  @useResult
  $Res call({String openOrderId});
}

/// @nodoc
class _$SubmitTpSlCopyWithImpl<$Res> implements $SubmitTpSlCopyWith<$Res> {
  _$SubmitTpSlCopyWithImpl(this._self, this._then);

  final SubmitTpSl _self;
  final $Res Function(SubmitTpSl) _then;

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? openOrderId = null,
  }) {
    return _then(SubmitTpSl(
      null == openOrderId
          ? _self.openOrderId
          : openOrderId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SubmitAdjustPrice implements OpenOrderEvent {
  const SubmitAdjustPrice(this.openOrderId);

  final String openOrderId;

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SubmitAdjustPriceCopyWith<SubmitAdjustPrice> get copyWith =>
      _$SubmitAdjustPriceCopyWithImpl<SubmitAdjustPrice>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SubmitAdjustPrice &&
            (identical(other.openOrderId, openOrderId) ||
                other.openOrderId == openOrderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, openOrderId);

  @override
  String toString() {
    return 'OpenOrderEvent.submitAdjustPrice(openOrderId: $openOrderId)';
  }
}

/// @nodoc
abstract mixin class $SubmitAdjustPriceCopyWith<$Res>
    implements $OpenOrderEventCopyWith<$Res> {
  factory $SubmitAdjustPriceCopyWith(
          SubmitAdjustPrice value, $Res Function(SubmitAdjustPrice) _then) =
      _$SubmitAdjustPriceCopyWithImpl;
  @useResult
  $Res call({String openOrderId});
}

/// @nodoc
class _$SubmitAdjustPriceCopyWithImpl<$Res>
    implements $SubmitAdjustPriceCopyWith<$Res> {
  _$SubmitAdjustPriceCopyWithImpl(this._self, this._then);

  final SubmitAdjustPrice _self;
  final $Res Function(SubmitAdjustPrice) _then;

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? openOrderId = null,
  }) {
    return _then(SubmitAdjustPrice(
      null == openOrderId
          ? _self.openOrderId
          : openOrderId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class CloseOpenOrder implements OpenOrderEvent {
  const CloseOpenOrder(this.openOrderId);

  final String openOrderId;

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CloseOpenOrderCopyWith<CloseOpenOrder> get copyWith =>
      _$CloseOpenOrderCopyWithImpl<CloseOpenOrder>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CloseOpenOrder &&
            (identical(other.openOrderId, openOrderId) ||
                other.openOrderId == openOrderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, openOrderId);

  @override
  String toString() {
    return 'OpenOrderEvent.closeOpenOrder(openOrderId: $openOrderId)';
  }
}

/// @nodoc
abstract mixin class $CloseOpenOrderCopyWith<$Res>
    implements $OpenOrderEventCopyWith<$Res> {
  factory $CloseOpenOrderCopyWith(
          CloseOpenOrder value, $Res Function(CloseOpenOrder) _then) =
      _$CloseOpenOrderCopyWithImpl;
  @useResult
  $Res call({String openOrderId});
}

/// @nodoc
class _$CloseOpenOrderCopyWithImpl<$Res>
    implements $CloseOpenOrderCopyWith<$Res> {
  _$CloseOpenOrderCopyWithImpl(this._self, this._then);

  final CloseOpenOrder _self;
  final $Res Function(CloseOpenOrder) _then;

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? openOrderId = null,
  }) {
    return _then(CloseOpenOrder(
      null == openOrderId
          ? _self.openOrderId
          : openOrderId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ResetTpsl implements OpenOrderEvent {
  const ResetTpsl(this.openOrderId);

  final String openOrderId;

  /// Create a copy of OpenOrderEvent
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
            (identical(other.openOrderId, openOrderId) ||
                other.openOrderId == openOrderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, openOrderId);

  @override
  String toString() {
    return 'OpenOrderEvent.resetTpsl(openOrderId: $openOrderId)';
  }
}

/// @nodoc
abstract mixin class $ResetTpslCopyWith<$Res>
    implements $OpenOrderEventCopyWith<$Res> {
  factory $ResetTpslCopyWith(ResetTpsl value, $Res Function(ResetTpsl) _then) =
      _$ResetTpslCopyWithImpl;
  @useResult
  $Res call({String openOrderId});
}

/// @nodoc
class _$ResetTpslCopyWithImpl<$Res> implements $ResetTpslCopyWith<$Res> {
  _$ResetTpslCopyWithImpl(this._self, this._then);

  final ResetTpsl _self;
  final $Res Function(ResetTpsl) _then;

  /// Create a copy of OpenOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? openOrderId = null,
  }) {
    return _then(ResetTpsl(
      null == openOrderId
          ? _self.openOrderId
          : openOrderId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
