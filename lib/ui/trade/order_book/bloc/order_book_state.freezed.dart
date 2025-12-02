// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order_book_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OrderBookState {
  AccuracyType get accuracyType;
  CurrencyType get buyCurrency;
  CurrencyType get sellCurrency;
  String get pairId;
  List<List<String>> get buy;
  List<List<String>> get sell;

  /// Create a copy of OrderBookState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OrderBookStateCopyWith<OrderBookState> get copyWith =>
      _$OrderBookStateCopyWithImpl<OrderBookState>(
          this as OrderBookState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OrderBookState &&
            (identical(other.accuracyType, accuracyType) ||
                other.accuracyType == accuracyType) &&
            (identical(other.buyCurrency, buyCurrency) ||
                other.buyCurrency == buyCurrency) &&
            (identical(other.sellCurrency, sellCurrency) ||
                other.sellCurrency == sellCurrency) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            const DeepCollectionEquality().equals(other.buy, buy) &&
            const DeepCollectionEquality().equals(other.sell, sell));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      accuracyType,
      buyCurrency,
      sellCurrency,
      pairId,
      const DeepCollectionEquality().hash(buy),
      const DeepCollectionEquality().hash(sell));

  @override
  String toString() {
    return 'OrderBookState(accuracyType: $accuracyType, buyCurrency: $buyCurrency, sellCurrency: $sellCurrency, pairId: $pairId, buy: $buy, sell: $sell)';
  }
}

/// @nodoc
abstract mixin class $OrderBookStateCopyWith<$Res> {
  factory $OrderBookStateCopyWith(
          OrderBookState value, $Res Function(OrderBookState) _then) =
      _$OrderBookStateCopyWithImpl;
  @useResult
  $Res call(
      {AccuracyType accuracyType,
      CurrencyType buyCurrency,
      CurrencyType sellCurrency,
      String pairId,
      List<List<String>> buy,
      List<List<String>> sell});
}

/// @nodoc
class _$OrderBookStateCopyWithImpl<$Res>
    implements $OrderBookStateCopyWith<$Res> {
  _$OrderBookStateCopyWithImpl(this._self, this._then);

  final OrderBookState _self;
  final $Res Function(OrderBookState) _then;

  /// Create a copy of OrderBookState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accuracyType = null,
    Object? buyCurrency = null,
    Object? sellCurrency = null,
    Object? pairId = null,
    Object? buy = null,
    Object? sell = null,
  }) {
    return _then(_self.copyWith(
      accuracyType: null == accuracyType
          ? _self.accuracyType
          : accuracyType // ignore: cast_nullable_to_non_nullable
              as AccuracyType,
      buyCurrency: null == buyCurrency
          ? _self.buyCurrency
          : buyCurrency // ignore: cast_nullable_to_non_nullable
              as CurrencyType,
      sellCurrency: null == sellCurrency
          ? _self.sellCurrency
          : sellCurrency // ignore: cast_nullable_to_non_nullable
              as CurrencyType,
      pairId: null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
      buy: null == buy
          ? _self.buy
          : buy // ignore: cast_nullable_to_non_nullable
              as List<List<String>>,
      sell: null == sell
          ? _self.sell
          : sell // ignore: cast_nullable_to_non_nullable
              as List<List<String>>,
    ));
  }
}

/// Adds pattern-matching-related methods to [OrderBookState].
extension OrderBookStatePatterns on OrderBookState {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_OrderBookState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OrderBookState() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_OrderBookState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OrderBookState():
        return $default(_that);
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
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_OrderBookState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OrderBookState() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            AccuracyType accuracyType,
            CurrencyType buyCurrency,
            CurrencyType sellCurrency,
            String pairId,
            List<List<String>> buy,
            List<List<String>> sell)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _OrderBookState() when $default != null:
        return $default(_that.accuracyType, _that.buyCurrency,
            _that.sellCurrency, _that.pairId, _that.buy, _that.sell);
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
  TResult when<TResult extends Object?>(
    TResult Function(
            AccuracyType accuracyType,
            CurrencyType buyCurrency,
            CurrencyType sellCurrency,
            String pairId,
            List<List<String>> buy,
            List<List<String>> sell)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OrderBookState():
        return $default(_that.accuracyType, _that.buyCurrency,
            _that.sellCurrency, _that.pairId, _that.buy, _that.sell);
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
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            AccuracyType accuracyType,
            CurrencyType buyCurrency,
            CurrencyType sellCurrency,
            String pairId,
            List<List<String>> buy,
            List<List<String>> sell)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _OrderBookState() when $default != null:
        return $default(_that.accuracyType, _that.buyCurrency,
            _that.sellCurrency, _that.pairId, _that.buy, _that.sell);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _OrderBookState implements OrderBookState {
  const _OrderBookState(
      {this.accuracyType = AccuracyType.digit2,
      this.buyCurrency = CurrencyType.eth,
      this.sellCurrency = CurrencyType.eth,
      this.pairId = '',
      final List<List<String>> buy = const [],
      final List<List<String>> sell = const []})
      : _buy = buy,
        _sell = sell;

  @override
  @JsonKey()
  final AccuracyType accuracyType;
  @override
  @JsonKey()
  final CurrencyType buyCurrency;
  @override
  @JsonKey()
  final CurrencyType sellCurrency;
  @override
  @JsonKey()
  final String pairId;
  final List<List<String>> _buy;
  @override
  @JsonKey()
  List<List<String>> get buy {
    if (_buy is EqualUnmodifiableListView) return _buy;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_buy);
  }

  final List<List<String>> _sell;
  @override
  @JsonKey()
  List<List<String>> get sell {
    if (_sell is EqualUnmodifiableListView) return _sell;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sell);
  }

  /// Create a copy of OrderBookState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OrderBookStateCopyWith<_OrderBookState> get copyWith =>
      __$OrderBookStateCopyWithImpl<_OrderBookState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OrderBookState &&
            (identical(other.accuracyType, accuracyType) ||
                other.accuracyType == accuracyType) &&
            (identical(other.buyCurrency, buyCurrency) ||
                other.buyCurrency == buyCurrency) &&
            (identical(other.sellCurrency, sellCurrency) ||
                other.sellCurrency == sellCurrency) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            const DeepCollectionEquality().equals(other._buy, _buy) &&
            const DeepCollectionEquality().equals(other._sell, _sell));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      accuracyType,
      buyCurrency,
      sellCurrency,
      pairId,
      const DeepCollectionEquality().hash(_buy),
      const DeepCollectionEquality().hash(_sell));

  @override
  String toString() {
    return 'OrderBookState(accuracyType: $accuracyType, buyCurrency: $buyCurrency, sellCurrency: $sellCurrency, pairId: $pairId, buy: $buy, sell: $sell)';
  }
}

/// @nodoc
abstract mixin class _$OrderBookStateCopyWith<$Res>
    implements $OrderBookStateCopyWith<$Res> {
  factory _$OrderBookStateCopyWith(
          _OrderBookState value, $Res Function(_OrderBookState) _then) =
      __$OrderBookStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {AccuracyType accuracyType,
      CurrencyType buyCurrency,
      CurrencyType sellCurrency,
      String pairId,
      List<List<String>> buy,
      List<List<String>> sell});
}

/// @nodoc
class __$OrderBookStateCopyWithImpl<$Res>
    implements _$OrderBookStateCopyWith<$Res> {
  __$OrderBookStateCopyWithImpl(this._self, this._then);

  final _OrderBookState _self;
  final $Res Function(_OrderBookState) _then;

  /// Create a copy of OrderBookState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? accuracyType = null,
    Object? buyCurrency = null,
    Object? sellCurrency = null,
    Object? pairId = null,
    Object? buy = null,
    Object? sell = null,
  }) {
    return _then(_OrderBookState(
      accuracyType: null == accuracyType
          ? _self.accuracyType
          : accuracyType // ignore: cast_nullable_to_non_nullable
              as AccuracyType,
      buyCurrency: null == buyCurrency
          ? _self.buyCurrency
          : buyCurrency // ignore: cast_nullable_to_non_nullable
              as CurrencyType,
      sellCurrency: null == sellCurrency
          ? _self.sellCurrency
          : sellCurrency // ignore: cast_nullable_to_non_nullable
              as CurrencyType,
      pairId: null == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String,
      buy: null == buy
          ? _self._buy
          : buy // ignore: cast_nullable_to_non_nullable
              as List<List<String>>,
      sell: null == sell
          ? _self._sell
          : sell // ignore: cast_nullable_to_non_nullable
              as List<List<String>>,
    ));
  }
}

// dart format on
