// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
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
