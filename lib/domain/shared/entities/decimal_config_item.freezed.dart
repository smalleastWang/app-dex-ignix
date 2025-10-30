// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'decimal_config_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DecimalConfigItem {
  @JsonKey(name: 'coin_code')
  String? get coinCode;
  @JsonKey(name: 'balance_decimal')
  int get balanceDecimal;
  @JsonKey(name: 'price_decimal')
  int get priceDecimal;
  @JsonKey(name: 'coin_name')
  String? get coinName;

  /// Create a copy of DecimalConfigItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DecimalConfigItemCopyWith<DecimalConfigItem> get copyWith =>
      _$DecimalConfigItemCopyWithImpl<DecimalConfigItem>(
          this as DecimalConfigItem, _$identity);

  /// Serializes this DecimalConfigItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DecimalConfigItem &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.balanceDecimal, balanceDecimal) ||
                other.balanceDecimal == balanceDecimal) &&
            (identical(other.priceDecimal, priceDecimal) ||
                other.priceDecimal == priceDecimal) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, coinCode, balanceDecimal, priceDecimal, coinName);

  @override
  String toString() {
    return 'DecimalConfigItem(coinCode: $coinCode, balanceDecimal: $balanceDecimal, priceDecimal: $priceDecimal, coinName: $coinName)';
  }
}

/// @nodoc
abstract mixin class $DecimalConfigItemCopyWith<$Res> {
  factory $DecimalConfigItemCopyWith(
          DecimalConfigItem value, $Res Function(DecimalConfigItem) _then) =
      _$DecimalConfigItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'balance_decimal') int balanceDecimal,
      @JsonKey(name: 'price_decimal') int priceDecimal,
      @JsonKey(name: 'coin_name') String? coinName});
}

/// @nodoc
class _$DecimalConfigItemCopyWithImpl<$Res>
    implements $DecimalConfigItemCopyWith<$Res> {
  _$DecimalConfigItemCopyWithImpl(this._self, this._then);

  final DecimalConfigItem _self;
  final $Res Function(DecimalConfigItem) _then;

  /// Create a copy of DecimalConfigItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? coinCode = freezed,
    Object? balanceDecimal = null,
    Object? priceDecimal = null,
    Object? coinName = freezed,
  }) {
    return _then(_self.copyWith(
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      balanceDecimal: null == balanceDecimal
          ? _self.balanceDecimal
          : balanceDecimal // ignore: cast_nullable_to_non_nullable
              as int,
      priceDecimal: null == priceDecimal
          ? _self.priceDecimal
          : priceDecimal // ignore: cast_nullable_to_non_nullable
              as int,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [DecimalConfigItem].
extension DecimalConfigItemPatterns on DecimalConfigItem {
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
    TResult Function(_DecimalConfigItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DecimalConfigItem() when $default != null:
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
    TResult Function(_DecimalConfigItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DecimalConfigItem():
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
    TResult? Function(_DecimalConfigItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DecimalConfigItem() when $default != null:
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
            @JsonKey(name: 'balance_decimal') int balanceDecimal,
            @JsonKey(name: 'price_decimal') int priceDecimal,
            @JsonKey(name: 'coin_name') String? coinName)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _DecimalConfigItem() when $default != null:
        return $default(_that.coinCode, _that.balanceDecimal,
            _that.priceDecimal, _that.coinName);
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
            @JsonKey(name: 'balance_decimal') int balanceDecimal,
            @JsonKey(name: 'price_decimal') int priceDecimal,
            @JsonKey(name: 'coin_name') String? coinName)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DecimalConfigItem():
        return $default(_that.coinCode, _that.balanceDecimal,
            _that.priceDecimal, _that.coinName);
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
            @JsonKey(name: 'balance_decimal') int balanceDecimal,
            @JsonKey(name: 'price_decimal') int priceDecimal,
            @JsonKey(name: 'coin_name') String? coinName)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _DecimalConfigItem() when $default != null:
        return $default(_that.coinCode, _that.balanceDecimal,
            _that.priceDecimal, _that.coinName);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _DecimalConfigItem implements DecimalConfigItem {
  const _DecimalConfigItem(
      {@JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'balance_decimal')
      this.balanceDecimal = DecimalConfigConstants.defaultBalanceDecimal,
      @JsonKey(name: 'price_decimal')
      this.priceDecimal = DecimalConfigConstants.defaultPriceDecimal,
      @JsonKey(name: 'coin_name') this.coinName});
  factory _DecimalConfigItem.fromJson(Map<String, dynamic> json) =>
      _$DecimalConfigItemFromJson(json);

  @override
  @JsonKey(name: 'coin_code')
  final String? coinCode;
  @override
  @JsonKey(name: 'balance_decimal')
  final int balanceDecimal;
  @override
  @JsonKey(name: 'price_decimal')
  final int priceDecimal;
  @override
  @JsonKey(name: 'coin_name')
  final String? coinName;

  /// Create a copy of DecimalConfigItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DecimalConfigItemCopyWith<_DecimalConfigItem> get copyWith =>
      __$DecimalConfigItemCopyWithImpl<_DecimalConfigItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DecimalConfigItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DecimalConfigItem &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.balanceDecimal, balanceDecimal) ||
                other.balanceDecimal == balanceDecimal) &&
            (identical(other.priceDecimal, priceDecimal) ||
                other.priceDecimal == priceDecimal) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, coinCode, balanceDecimal, priceDecimal, coinName);

  @override
  String toString() {
    return 'DecimalConfigItem(coinCode: $coinCode, balanceDecimal: $balanceDecimal, priceDecimal: $priceDecimal, coinName: $coinName)';
  }
}

/// @nodoc
abstract mixin class _$DecimalConfigItemCopyWith<$Res>
    implements $DecimalConfigItemCopyWith<$Res> {
  factory _$DecimalConfigItemCopyWith(
          _DecimalConfigItem value, $Res Function(_DecimalConfigItem) _then) =
      __$DecimalConfigItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'balance_decimal') int balanceDecimal,
      @JsonKey(name: 'price_decimal') int priceDecimal,
      @JsonKey(name: 'coin_name') String? coinName});
}

/// @nodoc
class __$DecimalConfigItemCopyWithImpl<$Res>
    implements _$DecimalConfigItemCopyWith<$Res> {
  __$DecimalConfigItemCopyWithImpl(this._self, this._then);

  final _DecimalConfigItem _self;
  final $Res Function(_DecimalConfigItem) _then;

  /// Create a copy of DecimalConfigItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? coinCode = freezed,
    Object? balanceDecimal = null,
    Object? priceDecimal = null,
    Object? coinName = freezed,
  }) {
    return _then(_DecimalConfigItem(
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      balanceDecimal: null == balanceDecimal
          ? _self.balanceDecimal
          : balanceDecimal // ignore: cast_nullable_to_non_nullable
              as int,
      priceDecimal: null == priceDecimal
          ? _self.priceDecimal
          : priceDecimal // ignore: cast_nullable_to_non_nullable
              as int,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
