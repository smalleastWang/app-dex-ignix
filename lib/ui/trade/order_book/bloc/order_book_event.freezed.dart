// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_book_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderBookEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is OrderBookEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OrderBookEvent()';
  }
}

/// @nodoc
class $OrderBookEventCopyWith<$Res> {
  $OrderBookEventCopyWith(OrderBookEvent _, $Res Function(OrderBookEvent) __);
}

/// Adds pattern-matching-related methods to [OrderBookEvent].
extension OrderBookEventPatterns on OrderBookEvent {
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
    TResult Function(SetBuyCurrency value)? setBuyCurrency,
    TResult Function(SetSellCurrency value)? setSellCurrency,
    TResult Function(SetAccuracyType value)? setAccuracyType,
    TResult Function(UpdateData value)? updateData,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case SetBuyCurrency() when setBuyCurrency != null:
        return setBuyCurrency(_that);
      case SetSellCurrency() when setSellCurrency != null:
        return setSellCurrency(_that);
      case SetAccuracyType() when setAccuracyType != null:
        return setAccuracyType(_that);
      case UpdateData() when updateData != null:
        return updateData(_that);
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
    required TResult Function(SetBuyCurrency value) setBuyCurrency,
    required TResult Function(SetSellCurrency value) setSellCurrency,
    required TResult Function(SetAccuracyType value) setAccuracyType,
    required TResult Function(UpdateData value) updateData,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial(_that);
      case SetBuyCurrency():
        return setBuyCurrency(_that);
      case SetSellCurrency():
        return setSellCurrency(_that);
      case SetAccuracyType():
        return setAccuracyType(_that);
      case UpdateData():
        return updateData(_that);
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
    TResult? Function(SetBuyCurrency value)? setBuyCurrency,
    TResult? Function(SetSellCurrency value)? setSellCurrency,
    TResult? Function(SetAccuracyType value)? setAccuracyType,
    TResult? Function(UpdateData value)? updateData,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that);
      case SetBuyCurrency() when setBuyCurrency != null:
        return setBuyCurrency(_that);
      case SetSellCurrency() when setSellCurrency != null:
        return setSellCurrency(_that);
      case SetAccuracyType() when setAccuracyType != null:
        return setAccuracyType(_that);
      case UpdateData() when updateData != null:
        return updateData(_that);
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
    TResult Function(String? pairId)? initial,
    TResult Function(CurrencyType currency)? setBuyCurrency,
    TResult Function(CurrencyType currency)? setSellCurrency,
    TResult Function(AccuracyType accuracyType)? setAccuracyType,
    TResult Function(TradeOrderBookResp orderBook)? updateData,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that.pairId);
      case SetBuyCurrency() when setBuyCurrency != null:
        return setBuyCurrency(_that.currency);
      case SetSellCurrency() when setSellCurrency != null:
        return setSellCurrency(_that.currency);
      case SetAccuracyType() when setAccuracyType != null:
        return setAccuracyType(_that.accuracyType);
      case UpdateData() when updateData != null:
        return updateData(_that.orderBook);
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
    required TResult Function(String? pairId) initial,
    required TResult Function(CurrencyType currency) setBuyCurrency,
    required TResult Function(CurrencyType currency) setSellCurrency,
    required TResult Function(AccuracyType accuracyType) setAccuracyType,
    required TResult Function(TradeOrderBookResp orderBook) updateData,
  }) {
    final _that = this;
    switch (_that) {
      case Initial():
        return initial(_that.pairId);
      case SetBuyCurrency():
        return setBuyCurrency(_that.currency);
      case SetSellCurrency():
        return setSellCurrency(_that.currency);
      case SetAccuracyType():
        return setAccuracyType(_that.accuracyType);
      case UpdateData():
        return updateData(_that.orderBook);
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
    TResult? Function(String? pairId)? initial,
    TResult? Function(CurrencyType currency)? setBuyCurrency,
    TResult? Function(CurrencyType currency)? setSellCurrency,
    TResult? Function(AccuracyType accuracyType)? setAccuracyType,
    TResult? Function(TradeOrderBookResp orderBook)? updateData,
  }) {
    final _that = this;
    switch (_that) {
      case Initial() when initial != null:
        return initial(_that.pairId);
      case SetBuyCurrency() when setBuyCurrency != null:
        return setBuyCurrency(_that.currency);
      case SetSellCurrency() when setSellCurrency != null:
        return setSellCurrency(_that.currency);
      case SetAccuracyType() when setAccuracyType != null:
        return setAccuracyType(_that.accuracyType);
      case UpdateData() when updateData != null:
        return updateData(_that.orderBook);
      case _:
        return null;
    }
  }
}

/// @nodoc

class Initial implements OrderBookEvent {
  const Initial({this.pairId});

  final String? pairId;

  /// Create a copy of OrderBookEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InitialCopyWith<Initial> get copyWith =>
      _$InitialCopyWithImpl<Initial>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Initial &&
            (identical(other.pairId, pairId) || other.pairId == pairId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pairId);

  @override
  String toString() {
    return 'OrderBookEvent.initial(pairId: $pairId)';
  }
}

/// @nodoc
abstract mixin class $InitialCopyWith<$Res>
    implements $OrderBookEventCopyWith<$Res> {
  factory $InitialCopyWith(Initial value, $Res Function(Initial) _then) =
      _$InitialCopyWithImpl;
  @useResult
  $Res call({String? pairId});
}

/// @nodoc
class _$InitialCopyWithImpl<$Res> implements $InitialCopyWith<$Res> {
  _$InitialCopyWithImpl(this._self, this._then);

  final Initial _self;
  final $Res Function(Initial) _then;

  /// Create a copy of OrderBookEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = freezed,
  }) {
    return _then(Initial(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class SetBuyCurrency implements OrderBookEvent {
  const SetBuyCurrency(this.currency);

  final CurrencyType currency;

  /// Create a copy of OrderBookEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetBuyCurrencyCopyWith<SetBuyCurrency> get copyWith =>
      _$SetBuyCurrencyCopyWithImpl<SetBuyCurrency>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetBuyCurrency &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @override
  int get hashCode => Object.hash(runtimeType, currency);

  @override
  String toString() {
    return 'OrderBookEvent.setBuyCurrency(currency: $currency)';
  }
}

/// @nodoc
abstract mixin class $SetBuyCurrencyCopyWith<$Res>
    implements $OrderBookEventCopyWith<$Res> {
  factory $SetBuyCurrencyCopyWith(
          SetBuyCurrency value, $Res Function(SetBuyCurrency) _then) =
      _$SetBuyCurrencyCopyWithImpl;
  @useResult
  $Res call({CurrencyType currency});
}

/// @nodoc
class _$SetBuyCurrencyCopyWithImpl<$Res>
    implements $SetBuyCurrencyCopyWith<$Res> {
  _$SetBuyCurrencyCopyWithImpl(this._self, this._then);

  final SetBuyCurrency _self;
  final $Res Function(SetBuyCurrency) _then;

  /// Create a copy of OrderBookEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? currency = null,
  }) {
    return _then(SetBuyCurrency(
      null == currency
          ? _self.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as CurrencyType,
    ));
  }
}

/// @nodoc

class SetSellCurrency implements OrderBookEvent {
  const SetSellCurrency(this.currency);

  final CurrencyType currency;

  /// Create a copy of OrderBookEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetSellCurrencyCopyWith<SetSellCurrency> get copyWith =>
      _$SetSellCurrencyCopyWithImpl<SetSellCurrency>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetSellCurrency &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @override
  int get hashCode => Object.hash(runtimeType, currency);

  @override
  String toString() {
    return 'OrderBookEvent.setSellCurrency(currency: $currency)';
  }
}

/// @nodoc
abstract mixin class $SetSellCurrencyCopyWith<$Res>
    implements $OrderBookEventCopyWith<$Res> {
  factory $SetSellCurrencyCopyWith(
          SetSellCurrency value, $Res Function(SetSellCurrency) _then) =
      _$SetSellCurrencyCopyWithImpl;
  @useResult
  $Res call({CurrencyType currency});
}

/// @nodoc
class _$SetSellCurrencyCopyWithImpl<$Res>
    implements $SetSellCurrencyCopyWith<$Res> {
  _$SetSellCurrencyCopyWithImpl(this._self, this._then);

  final SetSellCurrency _self;
  final $Res Function(SetSellCurrency) _then;

  /// Create a copy of OrderBookEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? currency = null,
  }) {
    return _then(SetSellCurrency(
      null == currency
          ? _self.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as CurrencyType,
    ));
  }
}

/// @nodoc

class SetAccuracyType implements OrderBookEvent {
  const SetAccuracyType(this.accuracyType);

  final AccuracyType accuracyType;

  /// Create a copy of OrderBookEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SetAccuracyTypeCopyWith<SetAccuracyType> get copyWith =>
      _$SetAccuracyTypeCopyWithImpl<SetAccuracyType>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SetAccuracyType &&
            (identical(other.accuracyType, accuracyType) ||
                other.accuracyType == accuracyType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, accuracyType);

  @override
  String toString() {
    return 'OrderBookEvent.setAccuracyType(accuracyType: $accuracyType)';
  }
}

/// @nodoc
abstract mixin class $SetAccuracyTypeCopyWith<$Res>
    implements $OrderBookEventCopyWith<$Res> {
  factory $SetAccuracyTypeCopyWith(
          SetAccuracyType value, $Res Function(SetAccuracyType) _then) =
      _$SetAccuracyTypeCopyWithImpl;
  @useResult
  $Res call({AccuracyType accuracyType});
}

/// @nodoc
class _$SetAccuracyTypeCopyWithImpl<$Res>
    implements $SetAccuracyTypeCopyWith<$Res> {
  _$SetAccuracyTypeCopyWithImpl(this._self, this._then);

  final SetAccuracyType _self;
  final $Res Function(SetAccuracyType) _then;

  /// Create a copy of OrderBookEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accuracyType = null,
  }) {
    return _then(SetAccuracyType(
      null == accuracyType
          ? _self.accuracyType
          : accuracyType // ignore: cast_nullable_to_non_nullable
              as AccuracyType,
    ));
  }
}

/// @nodoc

class UpdateData implements OrderBookEvent {
  const UpdateData(this.orderBook);

  final TradeOrderBookResp orderBook;

  /// Create a copy of OrderBookEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateDataCopyWith<UpdateData> get copyWith =>
      _$UpdateDataCopyWithImpl<UpdateData>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateData &&
            (identical(other.orderBook, orderBook) ||
                other.orderBook == orderBook));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderBook);

  @override
  String toString() {
    return 'OrderBookEvent.updateData(orderBook: $orderBook)';
  }
}

/// @nodoc
abstract mixin class $UpdateDataCopyWith<$Res>
    implements $OrderBookEventCopyWith<$Res> {
  factory $UpdateDataCopyWith(
          UpdateData value, $Res Function(UpdateData) _then) =
      _$UpdateDataCopyWithImpl;
  @useResult
  $Res call({TradeOrderBookResp orderBook});

  $TradeOrderBookRespCopyWith<$Res> get orderBook;
}

/// @nodoc
class _$UpdateDataCopyWithImpl<$Res> implements $UpdateDataCopyWith<$Res> {
  _$UpdateDataCopyWithImpl(this._self, this._then);

  final UpdateData _self;
  final $Res Function(UpdateData) _then;

  /// Create a copy of OrderBookEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? orderBook = null,
  }) {
    return _then(UpdateData(
      null == orderBook
          ? _self.orderBook
          : orderBook // ignore: cast_nullable_to_non_nullable
              as TradeOrderBookResp,
    ));
  }

  /// Create a copy of OrderBookEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TradeOrderBookRespCopyWith<$Res> get orderBook {
    return $TradeOrderBookRespCopyWith<$Res>(_self.orderBook, (value) {
      return _then(_self.copyWith(orderBook: value));
    });
  }
}

// dart format on
