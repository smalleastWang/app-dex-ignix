// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cross_equity_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CrossEquityItem {
  @JsonKey(name: 'coin_code')
  String? get coinCode;
  @JsonKey(name: 'cross_equity')
  String? get crossEquity;
  @JsonKey(name: 'cross_leverage')
  String? get crossLeverage;
  @JsonKey(name: 'cross_unpnl')
  String? get crossUnpnl;
  @JsonKey(name: 'cross_health')
  String? get crossHealth;
  @JsonKey(name: 'cross_prices')
  List<CrossPrices>? get crossPrices;
  @JsonKey(name: 'cross_available')
  String? get crossAvailable;
  @JsonKey(name: 'isolated_available')
  String? get isolatedAvailable;

  /// Create a copy of CrossEquityItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CrossEquityItemCopyWith<CrossEquityItem> get copyWith =>
      _$CrossEquityItemCopyWithImpl<CrossEquityItem>(
          this as CrossEquityItem, _$identity);

  /// Serializes this CrossEquityItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CrossEquityItem &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.crossEquity, crossEquity) ||
                other.crossEquity == crossEquity) &&
            (identical(other.crossLeverage, crossLeverage) ||
                other.crossLeverage == crossLeverage) &&
            (identical(other.crossUnpnl, crossUnpnl) ||
                other.crossUnpnl == crossUnpnl) &&
            (identical(other.crossHealth, crossHealth) ||
                other.crossHealth == crossHealth) &&
            const DeepCollectionEquality()
                .equals(other.crossPrices, crossPrices) &&
            (identical(other.crossAvailable, crossAvailable) ||
                other.crossAvailable == crossAvailable) &&
            (identical(other.isolatedAvailable, isolatedAvailable) ||
                other.isolatedAvailable == isolatedAvailable));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      coinCode,
      crossEquity,
      crossLeverage,
      crossUnpnl,
      crossHealth,
      const DeepCollectionEquality().hash(crossPrices),
      crossAvailable,
      isolatedAvailable);

  @override
  String toString() {
    return 'CrossEquityItem(coinCode: $coinCode, crossEquity: $crossEquity, crossLeverage: $crossLeverage, crossUnpnl: $crossUnpnl, crossHealth: $crossHealth, crossPrices: $crossPrices, crossAvailable: $crossAvailable, isolatedAvailable: $isolatedAvailable)';
  }
}

/// @nodoc
abstract mixin class $CrossEquityItemCopyWith<$Res> {
  factory $CrossEquityItemCopyWith(
          CrossEquityItem value, $Res Function(CrossEquityItem) _then) =
      _$CrossEquityItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'cross_equity') String? crossEquity,
      @JsonKey(name: 'cross_leverage') String? crossLeverage,
      @JsonKey(name: 'cross_unpnl') String? crossUnpnl,
      @JsonKey(name: 'cross_health') String? crossHealth,
      @JsonKey(name: 'cross_prices') List<CrossPrices>? crossPrices,
      @JsonKey(name: 'cross_available') String? crossAvailable,
      @JsonKey(name: 'isolated_available') String? isolatedAvailable});
}

/// @nodoc
class _$CrossEquityItemCopyWithImpl<$Res>
    implements $CrossEquityItemCopyWith<$Res> {
  _$CrossEquityItemCopyWithImpl(this._self, this._then);

  final CrossEquityItem _self;
  final $Res Function(CrossEquityItem) _then;

  /// Create a copy of CrossEquityItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? coinCode = freezed,
    Object? crossEquity = freezed,
    Object? crossLeverage = freezed,
    Object? crossUnpnl = freezed,
    Object? crossHealth = freezed,
    Object? crossPrices = freezed,
    Object? crossAvailable = freezed,
    Object? isolatedAvailable = freezed,
  }) {
    return _then(_self.copyWith(
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      crossEquity: freezed == crossEquity
          ? _self.crossEquity
          : crossEquity // ignore: cast_nullable_to_non_nullable
              as String?,
      crossLeverage: freezed == crossLeverage
          ? _self.crossLeverage
          : crossLeverage // ignore: cast_nullable_to_non_nullable
              as String?,
      crossUnpnl: freezed == crossUnpnl
          ? _self.crossUnpnl
          : crossUnpnl // ignore: cast_nullable_to_non_nullable
              as String?,
      crossHealth: freezed == crossHealth
          ? _self.crossHealth
          : crossHealth // ignore: cast_nullable_to_non_nullable
              as String?,
      crossPrices: freezed == crossPrices
          ? _self.crossPrices
          : crossPrices // ignore: cast_nullable_to_non_nullable
              as List<CrossPrices>?,
      crossAvailable: freezed == crossAvailable
          ? _self.crossAvailable
          : crossAvailable // ignore: cast_nullable_to_non_nullable
              as String?,
      isolatedAvailable: freezed == isolatedAvailable
          ? _self.isolatedAvailable
          : isolatedAvailable // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CrossEquityItem].
extension CrossEquityItemPatterns on CrossEquityItem {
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
    TResult Function(_CrossEquityItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CrossEquityItem() when $default != null:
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
    TResult Function(_CrossEquityItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossEquityItem():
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
    TResult? Function(_CrossEquityItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossEquityItem() when $default != null:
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
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'cross_equity') String? crossEquity,
            @JsonKey(name: 'cross_leverage') String? crossLeverage,
            @JsonKey(name: 'cross_unpnl') String? crossUnpnl,
            @JsonKey(name: 'cross_health') String? crossHealth,
            @JsonKey(name: 'cross_prices') List<CrossPrices>? crossPrices,
            @JsonKey(name: 'cross_available') String? crossAvailable,
            @JsonKey(name: 'isolated_available') String? isolatedAvailable)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CrossEquityItem() when $default != null:
        return $default(
            _that.coinCode,
            _that.crossEquity,
            _that.crossLeverage,
            _that.crossUnpnl,
            _that.crossHealth,
            _that.crossPrices,
            _that.crossAvailable,
            _that.isolatedAvailable);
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
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'cross_equity') String? crossEquity,
            @JsonKey(name: 'cross_leverage') String? crossLeverage,
            @JsonKey(name: 'cross_unpnl') String? crossUnpnl,
            @JsonKey(name: 'cross_health') String? crossHealth,
            @JsonKey(name: 'cross_prices') List<CrossPrices>? crossPrices,
            @JsonKey(name: 'cross_available') String? crossAvailable,
            @JsonKey(name: 'isolated_available') String? isolatedAvailable)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossEquityItem():
        return $default(
            _that.coinCode,
            _that.crossEquity,
            _that.crossLeverage,
            _that.crossUnpnl,
            _that.crossHealth,
            _that.crossPrices,
            _that.crossAvailable,
            _that.isolatedAvailable);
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
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'cross_equity') String? crossEquity,
            @JsonKey(name: 'cross_leverage') String? crossLeverage,
            @JsonKey(name: 'cross_unpnl') String? crossUnpnl,
            @JsonKey(name: 'cross_health') String? crossHealth,
            @JsonKey(name: 'cross_prices') List<CrossPrices>? crossPrices,
            @JsonKey(name: 'cross_available') String? crossAvailable,
            @JsonKey(name: 'isolated_available') String? isolatedAvailable)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossEquityItem() when $default != null:
        return $default(
            _that.coinCode,
            _that.crossEquity,
            _that.crossLeverage,
            _that.crossUnpnl,
            _that.crossHealth,
            _that.crossPrices,
            _that.crossAvailable,
            _that.isolatedAvailable);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CrossEquityItem implements CrossEquityItem {
  const _CrossEquityItem(
      {@JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'cross_equity') this.crossEquity,
      @JsonKey(name: 'cross_leverage') this.crossLeverage,
      @JsonKey(name: 'cross_unpnl') this.crossUnpnl,
      @JsonKey(name: 'cross_health') this.crossHealth,
      @JsonKey(name: 'cross_prices') final List<CrossPrices>? crossPrices,
      @JsonKey(name: 'cross_available') this.crossAvailable,
      @JsonKey(name: 'isolated_available') this.isolatedAvailable})
      : _crossPrices = crossPrices;
  factory _CrossEquityItem.fromJson(Map<String, dynamic> json) =>
      _$CrossEquityItemFromJson(json);

  @override
  @JsonKey(name: 'coin_code')
  final String? coinCode;
  @override
  @JsonKey(name: 'cross_equity')
  final String? crossEquity;
  @override
  @JsonKey(name: 'cross_leverage')
  final String? crossLeverage;
  @override
  @JsonKey(name: 'cross_unpnl')
  final String? crossUnpnl;
  @override
  @JsonKey(name: 'cross_health')
  final String? crossHealth;
  final List<CrossPrices>? _crossPrices;
  @override
  @JsonKey(name: 'cross_prices')
  List<CrossPrices>? get crossPrices {
    final value = _crossPrices;
    if (value == null) return null;
    if (_crossPrices is EqualUnmodifiableListView) return _crossPrices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'cross_available')
  final String? crossAvailable;
  @override
  @JsonKey(name: 'isolated_available')
  final String? isolatedAvailable;

  /// Create a copy of CrossEquityItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CrossEquityItemCopyWith<_CrossEquityItem> get copyWith =>
      __$CrossEquityItemCopyWithImpl<_CrossEquityItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CrossEquityItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CrossEquityItem &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.crossEquity, crossEquity) ||
                other.crossEquity == crossEquity) &&
            (identical(other.crossLeverage, crossLeverage) ||
                other.crossLeverage == crossLeverage) &&
            (identical(other.crossUnpnl, crossUnpnl) ||
                other.crossUnpnl == crossUnpnl) &&
            (identical(other.crossHealth, crossHealth) ||
                other.crossHealth == crossHealth) &&
            const DeepCollectionEquality()
                .equals(other._crossPrices, _crossPrices) &&
            (identical(other.crossAvailable, crossAvailable) ||
                other.crossAvailable == crossAvailable) &&
            (identical(other.isolatedAvailable, isolatedAvailable) ||
                other.isolatedAvailable == isolatedAvailable));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      coinCode,
      crossEquity,
      crossLeverage,
      crossUnpnl,
      crossHealth,
      const DeepCollectionEquality().hash(_crossPrices),
      crossAvailable,
      isolatedAvailable);

  @override
  String toString() {
    return 'CrossEquityItem(coinCode: $coinCode, crossEquity: $crossEquity, crossLeverage: $crossLeverage, crossUnpnl: $crossUnpnl, crossHealth: $crossHealth, crossPrices: $crossPrices, crossAvailable: $crossAvailable, isolatedAvailable: $isolatedAvailable)';
  }
}

/// @nodoc
abstract mixin class _$CrossEquityItemCopyWith<$Res>
    implements $CrossEquityItemCopyWith<$Res> {
  factory _$CrossEquityItemCopyWith(
          _CrossEquityItem value, $Res Function(_CrossEquityItem) _then) =
      __$CrossEquityItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'cross_equity') String? crossEquity,
      @JsonKey(name: 'cross_leverage') String? crossLeverage,
      @JsonKey(name: 'cross_unpnl') String? crossUnpnl,
      @JsonKey(name: 'cross_health') String? crossHealth,
      @JsonKey(name: 'cross_prices') List<CrossPrices>? crossPrices,
      @JsonKey(name: 'cross_available') String? crossAvailable,
      @JsonKey(name: 'isolated_available') String? isolatedAvailable});
}

/// @nodoc
class __$CrossEquityItemCopyWithImpl<$Res>
    implements _$CrossEquityItemCopyWith<$Res> {
  __$CrossEquityItemCopyWithImpl(this._self, this._then);

  final _CrossEquityItem _self;
  final $Res Function(_CrossEquityItem) _then;

  /// Create a copy of CrossEquityItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coinCode = freezed,
    Object? crossEquity = freezed,
    Object? crossLeverage = freezed,
    Object? crossUnpnl = freezed,
    Object? crossHealth = freezed,
    Object? crossPrices = freezed,
    Object? crossAvailable = freezed,
    Object? isolatedAvailable = freezed,
  }) {
    return _then(_CrossEquityItem(
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      crossEquity: freezed == crossEquity
          ? _self.crossEquity
          : crossEquity // ignore: cast_nullable_to_non_nullable
              as String?,
      crossLeverage: freezed == crossLeverage
          ? _self.crossLeverage
          : crossLeverage // ignore: cast_nullable_to_non_nullable
              as String?,
      crossUnpnl: freezed == crossUnpnl
          ? _self.crossUnpnl
          : crossUnpnl // ignore: cast_nullable_to_non_nullable
              as String?,
      crossHealth: freezed == crossHealth
          ? _self.crossHealth
          : crossHealth // ignore: cast_nullable_to_non_nullable
              as String?,
      crossPrices: freezed == crossPrices
          ? _self._crossPrices
          : crossPrices // ignore: cast_nullable_to_non_nullable
              as List<CrossPrices>?,
      crossAvailable: freezed == crossAvailable
          ? _self.crossAvailable
          : crossAvailable // ignore: cast_nullable_to_non_nullable
              as String?,
      isolatedAvailable: freezed == isolatedAvailable
          ? _self.isolatedAvailable
          : isolatedAvailable // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
mixin _$CrossPrices {
  @JsonKey(name: 'id')
  String? get id;
  @JsonKey(name: 'liq_price')
  String? get liqPrice;
  @JsonKey(name: 'bkpt_price')
  String? get bkptPrice;
  @JsonKey(name: 'margin_type')
  int? get marginType;
  @JsonKey(name: 'mmr')
  String? get mmr;
  @JsonKey(name: 'unpnl')
  String? get unpnl;
  @JsonKey(name: 'unpnlUsd')
  String? get unpnlUsd;

  /// Create a copy of CrossPrices
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CrossPricesCopyWith<CrossPrices> get copyWith =>
      _$CrossPricesCopyWithImpl<CrossPrices>(this as CrossPrices, _$identity);

  /// Serializes this CrossPrices to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CrossPrices &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.liqPrice, liqPrice) ||
                other.liqPrice == liqPrice) &&
            (identical(other.bkptPrice, bkptPrice) ||
                other.bkptPrice == bkptPrice) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.mmr, mmr) || other.mmr == mmr) &&
            (identical(other.unpnl, unpnl) || other.unpnl == unpnl) &&
            (identical(other.unpnlUsd, unpnlUsd) ||
                other.unpnlUsd == unpnlUsd));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, liqPrice, bkptPrice, marginType, mmr, unpnl, unpnlUsd);

  @override
  String toString() {
    return 'CrossPrices(id: $id, liqPrice: $liqPrice, bkptPrice: $bkptPrice, marginType: $marginType, mmr: $mmr, unpnl: $unpnl, unpnlUsd: $unpnlUsd)';
  }
}

/// @nodoc
abstract mixin class $CrossPricesCopyWith<$Res> {
  factory $CrossPricesCopyWith(
          CrossPrices value, $Res Function(CrossPrices) _then) =
      _$CrossPricesCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      @JsonKey(name: 'liq_price') String? liqPrice,
      @JsonKey(name: 'bkpt_price') String? bkptPrice,
      @JsonKey(name: 'margin_type') int? marginType,
      @JsonKey(name: 'mmr') String? mmr,
      @JsonKey(name: 'unpnl') String? unpnl,
      @JsonKey(name: 'unpnlUsd') String? unpnlUsd});
}

/// @nodoc
class _$CrossPricesCopyWithImpl<$Res> implements $CrossPricesCopyWith<$Res> {
  _$CrossPricesCopyWithImpl(this._self, this._then);

  final CrossPrices _self;
  final $Res Function(CrossPrices) _then;

  /// Create a copy of CrossPrices
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? liqPrice = freezed,
    Object? bkptPrice = freezed,
    Object? marginType = freezed,
    Object? mmr = freezed,
    Object? unpnl = freezed,
    Object? unpnlUsd = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      liqPrice: freezed == liqPrice
          ? _self.liqPrice
          : liqPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      bkptPrice: freezed == bkptPrice
          ? _self.bkptPrice
          : bkptPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      marginType: freezed == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int?,
      mmr: freezed == mmr
          ? _self.mmr
          : mmr // ignore: cast_nullable_to_non_nullable
              as String?,
      unpnl: freezed == unpnl
          ? _self.unpnl
          : unpnl // ignore: cast_nullable_to_non_nullable
              as String?,
      unpnlUsd: freezed == unpnlUsd
          ? _self.unpnlUsd
          : unpnlUsd // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CrossPrices].
extension CrossPricesPatterns on CrossPrices {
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
    TResult Function(_CrossPrices value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CrossPrices() when $default != null:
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
    TResult Function(_CrossPrices value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossPrices():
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
    TResult? Function(_CrossPrices value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossPrices() when $default != null:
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
            @JsonKey(name: 'id') String? id,
            @JsonKey(name: 'liq_price') String? liqPrice,
            @JsonKey(name: 'bkpt_price') String? bkptPrice,
            @JsonKey(name: 'margin_type') int? marginType,
            @JsonKey(name: 'mmr') String? mmr,
            @JsonKey(name: 'unpnl') String? unpnl,
            @JsonKey(name: 'unpnlUsd') String? unpnlUsd)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CrossPrices() when $default != null:
        return $default(_that.id, _that.liqPrice, _that.bkptPrice,
            _that.marginType, _that.mmr, _that.unpnl, _that.unpnlUsd);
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
            @JsonKey(name: 'id') String? id,
            @JsonKey(name: 'liq_price') String? liqPrice,
            @JsonKey(name: 'bkpt_price') String? bkptPrice,
            @JsonKey(name: 'margin_type') int? marginType,
            @JsonKey(name: 'mmr') String? mmr,
            @JsonKey(name: 'unpnl') String? unpnl,
            @JsonKey(name: 'unpnlUsd') String? unpnlUsd)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossPrices():
        return $default(_that.id, _that.liqPrice, _that.bkptPrice,
            _that.marginType, _that.mmr, _that.unpnl, _that.unpnlUsd);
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
            @JsonKey(name: 'id') String? id,
            @JsonKey(name: 'liq_price') String? liqPrice,
            @JsonKey(name: 'bkpt_price') String? bkptPrice,
            @JsonKey(name: 'margin_type') int? marginType,
            @JsonKey(name: 'mmr') String? mmr,
            @JsonKey(name: 'unpnl') String? unpnl,
            @JsonKey(name: 'unpnlUsd') String? unpnlUsd)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossPrices() when $default != null:
        return $default(_that.id, _that.liqPrice, _that.bkptPrice,
            _that.marginType, _that.mmr, _that.unpnl, _that.unpnlUsd);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CrossPrices implements CrossPrices {
  const _CrossPrices(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'liq_price') this.liqPrice,
      @JsonKey(name: 'bkpt_price') this.bkptPrice,
      @JsonKey(name: 'margin_type') this.marginType,
      @JsonKey(name: 'mmr') this.mmr,
      @JsonKey(name: 'unpnl') this.unpnl,
      @JsonKey(name: 'unpnlUsd') this.unpnlUsd});
  factory _CrossPrices.fromJson(Map<String, dynamic> json) =>
      _$CrossPricesFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  @JsonKey(name: 'liq_price')
  final String? liqPrice;
  @override
  @JsonKey(name: 'bkpt_price')
  final String? bkptPrice;
  @override
  @JsonKey(name: 'margin_type')
  final int? marginType;
  @override
  @JsonKey(name: 'mmr')
  final String? mmr;
  @override
  @JsonKey(name: 'unpnl')
  final String? unpnl;
  @override
  @JsonKey(name: 'unpnlUsd')
  final String? unpnlUsd;

  /// Create a copy of CrossPrices
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CrossPricesCopyWith<_CrossPrices> get copyWith =>
      __$CrossPricesCopyWithImpl<_CrossPrices>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CrossPricesToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CrossPrices &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.liqPrice, liqPrice) ||
                other.liqPrice == liqPrice) &&
            (identical(other.bkptPrice, bkptPrice) ||
                other.bkptPrice == bkptPrice) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.mmr, mmr) || other.mmr == mmr) &&
            (identical(other.unpnl, unpnl) || other.unpnl == unpnl) &&
            (identical(other.unpnlUsd, unpnlUsd) ||
                other.unpnlUsd == unpnlUsd));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, liqPrice, bkptPrice, marginType, mmr, unpnl, unpnlUsd);

  @override
  String toString() {
    return 'CrossPrices(id: $id, liqPrice: $liqPrice, bkptPrice: $bkptPrice, marginType: $marginType, mmr: $mmr, unpnl: $unpnl, unpnlUsd: $unpnlUsd)';
  }
}

/// @nodoc
abstract mixin class _$CrossPricesCopyWith<$Res>
    implements $CrossPricesCopyWith<$Res> {
  factory _$CrossPricesCopyWith(
          _CrossPrices value, $Res Function(_CrossPrices) _then) =
      __$CrossPricesCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      @JsonKey(name: 'liq_price') String? liqPrice,
      @JsonKey(name: 'bkpt_price') String? bkptPrice,
      @JsonKey(name: 'margin_type') int? marginType,
      @JsonKey(name: 'mmr') String? mmr,
      @JsonKey(name: 'unpnl') String? unpnl,
      @JsonKey(name: 'unpnlUsd') String? unpnlUsd});
}

/// @nodoc
class __$CrossPricesCopyWithImpl<$Res> implements _$CrossPricesCopyWith<$Res> {
  __$CrossPricesCopyWithImpl(this._self, this._then);

  final _CrossPrices _self;
  final $Res Function(_CrossPrices) _then;

  /// Create a copy of CrossPrices
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? liqPrice = freezed,
    Object? bkptPrice = freezed,
    Object? marginType = freezed,
    Object? mmr = freezed,
    Object? unpnl = freezed,
    Object? unpnlUsd = freezed,
  }) {
    return _then(_CrossPrices(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      liqPrice: freezed == liqPrice
          ? _self.liqPrice
          : liqPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      bkptPrice: freezed == bkptPrice
          ? _self.bkptPrice
          : bkptPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      marginType: freezed == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int?,
      mmr: freezed == mmr
          ? _self.mmr
          : mmr // ignore: cast_nullable_to_non_nullable
              as String?,
      unpnl: freezed == unpnl
          ? _self.unpnl
          : unpnl // ignore: cast_nullable_to_non_nullable
              as String?,
      unpnlUsd: freezed == unpnlUsd
          ? _self.unpnlUsd
          : unpnlUsd // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
