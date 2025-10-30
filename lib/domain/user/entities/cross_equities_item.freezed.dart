// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cross_equities_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CrossEquitiesItem {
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

  /// Create a copy of CrossEquitiesItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CrossEquitiesItemCopyWith<CrossEquitiesItem> get copyWith =>
      _$CrossEquitiesItemCopyWithImpl<CrossEquitiesItem>(
          this as CrossEquitiesItem, _$identity);

  /// Serializes this CrossEquitiesItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CrossEquitiesItem &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.crossEquity, crossEquity) ||
                other.crossEquity == crossEquity) &&
            (identical(other.crossLeverage, crossLeverage) ||
                other.crossLeverage == crossLeverage) &&
            (identical(other.crossUnpnl, crossUnpnl) ||
                other.crossUnpnl == crossUnpnl) &&
            (identical(other.crossHealth, crossHealth) ||
                other.crossHealth == crossHealth));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, coinCode, crossEquity,
      crossLeverage, crossUnpnl, crossHealth);

  @override
  String toString() {
    return 'CrossEquitiesItem(coinCode: $coinCode, crossEquity: $crossEquity, crossLeverage: $crossLeverage, crossUnpnl: $crossUnpnl, crossHealth: $crossHealth)';
  }
}

/// @nodoc
abstract mixin class $CrossEquitiesItemCopyWith<$Res> {
  factory $CrossEquitiesItemCopyWith(
          CrossEquitiesItem value, $Res Function(CrossEquitiesItem) _then) =
      _$CrossEquitiesItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'cross_equity') String? crossEquity,
      @JsonKey(name: 'cross_leverage') String? crossLeverage,
      @JsonKey(name: 'cross_unpnl') String? crossUnpnl,
      @JsonKey(name: 'cross_health') String? crossHealth});
}

/// @nodoc
class _$CrossEquitiesItemCopyWithImpl<$Res>
    implements $CrossEquitiesItemCopyWith<$Res> {
  _$CrossEquitiesItemCopyWithImpl(this._self, this._then);

  final CrossEquitiesItem _self;
  final $Res Function(CrossEquitiesItem) _then;

  /// Create a copy of CrossEquitiesItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? coinCode = freezed,
    Object? crossEquity = freezed,
    Object? crossLeverage = freezed,
    Object? crossUnpnl = freezed,
    Object? crossHealth = freezed,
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
    ));
  }
}

/// Adds pattern-matching-related methods to [CrossEquitiesItem].
extension CrossEquitiesItemPatterns on CrossEquitiesItem {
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
    TResult Function(_CrossEquitiesItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CrossEquitiesItem() when $default != null:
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
    TResult Function(_CrossEquitiesItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossEquitiesItem():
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
    TResult? Function(_CrossEquitiesItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossEquitiesItem() when $default != null:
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
            @JsonKey(name: 'cross_health') String? crossHealth)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CrossEquitiesItem() when $default != null:
        return $default(_that.coinCode, _that.crossEquity, _that.crossLeverage,
            _that.crossUnpnl, _that.crossHealth);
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
            @JsonKey(name: 'cross_health') String? crossHealth)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossEquitiesItem():
        return $default(_that.coinCode, _that.crossEquity, _that.crossLeverage,
            _that.crossUnpnl, _that.crossHealth);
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
            @JsonKey(name: 'cross_health') String? crossHealth)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CrossEquitiesItem() when $default != null:
        return $default(_that.coinCode, _that.crossEquity, _that.crossLeverage,
            _that.crossUnpnl, _that.crossHealth);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CrossEquitiesItem implements CrossEquitiesItem {
  const _CrossEquitiesItem(
      {@JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'cross_equity') this.crossEquity,
      @JsonKey(name: 'cross_leverage') this.crossLeverage,
      @JsonKey(name: 'cross_unpnl') this.crossUnpnl,
      @JsonKey(name: 'cross_health') this.crossHealth});
  factory _CrossEquitiesItem.fromJson(Map<String, dynamic> json) =>
      _$CrossEquitiesItemFromJson(json);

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

  /// Create a copy of CrossEquitiesItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CrossEquitiesItemCopyWith<_CrossEquitiesItem> get copyWith =>
      __$CrossEquitiesItemCopyWithImpl<_CrossEquitiesItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CrossEquitiesItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CrossEquitiesItem &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.crossEquity, crossEquity) ||
                other.crossEquity == crossEquity) &&
            (identical(other.crossLeverage, crossLeverage) ||
                other.crossLeverage == crossLeverage) &&
            (identical(other.crossUnpnl, crossUnpnl) ||
                other.crossUnpnl == crossUnpnl) &&
            (identical(other.crossHealth, crossHealth) ||
                other.crossHealth == crossHealth));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, coinCode, crossEquity,
      crossLeverage, crossUnpnl, crossHealth);

  @override
  String toString() {
    return 'CrossEquitiesItem(coinCode: $coinCode, crossEquity: $crossEquity, crossLeverage: $crossLeverage, crossUnpnl: $crossUnpnl, crossHealth: $crossHealth)';
  }
}

/// @nodoc
abstract mixin class _$CrossEquitiesItemCopyWith<$Res>
    implements $CrossEquitiesItemCopyWith<$Res> {
  factory _$CrossEquitiesItemCopyWith(
          _CrossEquitiesItem value, $Res Function(_CrossEquitiesItem) _then) =
      __$CrossEquitiesItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'cross_equity') String? crossEquity,
      @JsonKey(name: 'cross_leverage') String? crossLeverage,
      @JsonKey(name: 'cross_unpnl') String? crossUnpnl,
      @JsonKey(name: 'cross_health') String? crossHealth});
}

/// @nodoc
class __$CrossEquitiesItemCopyWithImpl<$Res>
    implements _$CrossEquitiesItemCopyWith<$Res> {
  __$CrossEquitiesItemCopyWithImpl(this._self, this._then);

  final _CrossEquitiesItem _self;
  final $Res Function(_CrossEquitiesItem) _then;

  /// Create a copy of CrossEquitiesItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coinCode = freezed,
    Object? crossEquity = freezed,
    Object? crossLeverage = freezed,
    Object? crossUnpnl = freezed,
    Object? crossHealth = freezed,
  }) {
    return _then(_CrossEquitiesItem(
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
    ));
  }
}

// dart format on
