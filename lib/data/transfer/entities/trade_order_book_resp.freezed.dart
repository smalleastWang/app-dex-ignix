// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trade_order_book_resp.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TradeOrderBookResp {
  @JsonKey(name: 'pair_id')
  String? get pairId;
  @JsonKey(name: 'buy')
  List<List<String>>? get buy;
  @JsonKey(name: 'sell')
  List<List<String>>? get sell;

  /// Create a copy of TradeOrderBookResp
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TradeOrderBookRespCopyWith<TradeOrderBookResp> get copyWith =>
      _$TradeOrderBookRespCopyWithImpl<TradeOrderBookResp>(
          this as TradeOrderBookResp, _$identity);

  /// Serializes this TradeOrderBookResp to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TradeOrderBookResp &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            const DeepCollectionEquality().equals(other.buy, buy) &&
            const DeepCollectionEquality().equals(other.sell, sell));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      pairId,
      const DeepCollectionEquality().hash(buy),
      const DeepCollectionEquality().hash(sell));

  @override
  String toString() {
    return 'TradeOrderBookResp(pairId: $pairId, buy: $buy, sell: $sell)';
  }
}

/// @nodoc
abstract mixin class $TradeOrderBookRespCopyWith<$Res> {
  factory $TradeOrderBookRespCopyWith(
          TradeOrderBookResp value, $Res Function(TradeOrderBookResp) _then) =
      _$TradeOrderBookRespCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'buy') List<List<String>>? buy,
      @JsonKey(name: 'sell') List<List<String>>? sell});
}

/// @nodoc
class _$TradeOrderBookRespCopyWithImpl<$Res>
    implements $TradeOrderBookRespCopyWith<$Res> {
  _$TradeOrderBookRespCopyWithImpl(this._self, this._then);

  final TradeOrderBookResp _self;
  final $Res Function(TradeOrderBookResp) _then;

  /// Create a copy of TradeOrderBookResp
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pairId = freezed,
    Object? buy = freezed,
    Object? sell = freezed,
  }) {
    return _then(_self.copyWith(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      buy: freezed == buy
          ? _self.buy
          : buy // ignore: cast_nullable_to_non_nullable
              as List<List<String>>?,
      sell: freezed == sell
          ? _self.sell
          : sell // ignore: cast_nullable_to_non_nullable
              as List<List<String>>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [TradeOrderBookResp].
extension TradeOrderBookRespPatterns on TradeOrderBookResp {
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
    TResult Function(_TradeOrderBookResp value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TradeOrderBookResp() when $default != null:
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
    TResult Function(_TradeOrderBookResp value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeOrderBookResp():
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
    TResult? Function(_TradeOrderBookResp value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeOrderBookResp() when $default != null:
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
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'buy') List<List<String>>? buy,
            @JsonKey(name: 'sell') List<List<String>>? sell)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _TradeOrderBookResp() when $default != null:
        return $default(_that.pairId, _that.buy, _that.sell);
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
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'buy') List<List<String>>? buy,
            @JsonKey(name: 'sell') List<List<String>>? sell)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeOrderBookResp():
        return $default(_that.pairId, _that.buy, _that.sell);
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
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'buy') List<List<String>>? buy,
            @JsonKey(name: 'sell') List<List<String>>? sell)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _TradeOrderBookResp() when $default != null:
        return $default(_that.pairId, _that.buy, _that.sell);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _TradeOrderBookResp implements TradeOrderBookResp {
  const _TradeOrderBookResp(
      {@JsonKey(name: 'pair_id') this.pairId,
      @JsonKey(name: 'buy') final List<List<String>>? buy,
      @JsonKey(name: 'sell') final List<List<String>>? sell})
      : _buy = buy,
        _sell = sell;
  factory _TradeOrderBookResp.fromJson(Map<String, dynamic> json) =>
      _$TradeOrderBookRespFromJson(json);

  @override
  @JsonKey(name: 'pair_id')
  final String? pairId;
  final List<List<String>>? _buy;
  @override
  @JsonKey(name: 'buy')
  List<List<String>>? get buy {
    final value = _buy;
    if (value == null) return null;
    if (_buy is EqualUnmodifiableListView) return _buy;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<List<String>>? _sell;
  @override
  @JsonKey(name: 'sell')
  List<List<String>>? get sell {
    final value = _sell;
    if (value == null) return null;
    if (_sell is EqualUnmodifiableListView) return _sell;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of TradeOrderBookResp
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$TradeOrderBookRespCopyWith<_TradeOrderBookResp> get copyWith =>
      __$TradeOrderBookRespCopyWithImpl<_TradeOrderBookResp>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$TradeOrderBookRespToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _TradeOrderBookResp &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            const DeepCollectionEquality().equals(other._buy, _buy) &&
            const DeepCollectionEquality().equals(other._sell, _sell));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      pairId,
      const DeepCollectionEquality().hash(_buy),
      const DeepCollectionEquality().hash(_sell));

  @override
  String toString() {
    return 'TradeOrderBookResp(pairId: $pairId, buy: $buy, sell: $sell)';
  }
}

/// @nodoc
abstract mixin class _$TradeOrderBookRespCopyWith<$Res>
    implements $TradeOrderBookRespCopyWith<$Res> {
  factory _$TradeOrderBookRespCopyWith(
          _TradeOrderBookResp value, $Res Function(_TradeOrderBookResp) _then) =
      __$TradeOrderBookRespCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'buy') List<List<String>>? buy,
      @JsonKey(name: 'sell') List<List<String>>? sell});
}

/// @nodoc
class __$TradeOrderBookRespCopyWithImpl<$Res>
    implements _$TradeOrderBookRespCopyWith<$Res> {
  __$TradeOrderBookRespCopyWithImpl(this._self, this._then);

  final _TradeOrderBookResp _self;
  final $Res Function(_TradeOrderBookResp) _then;

  /// Create a copy of TradeOrderBookResp
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? pairId = freezed,
    Object? buy = freezed,
    Object? sell = freezed,
  }) {
    return _then(_TradeOrderBookResp(
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      buy: freezed == buy
          ? _self._buy
          : buy // ignore: cast_nullable_to_non_nullable
              as List<List<String>>?,
      sell: freezed == sell
          ? _self._sell
          : sell // ignore: cast_nullable_to_non_nullable
              as List<List<String>>?,
    ));
  }
}

// dart format on
