// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'collateral_list_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CollateralListItem {
  @JsonKey(name: 'id')
  int? get id;
  @JsonKey(name: 'pool_id')
  int? get poolId;
  @JsonKey(name: 'coin_code')
  String? get coinCode;
  @JsonKey(name: 'coin_name')
  String? get coinName;
  @JsonKey(name: 'collateral_logo')
  String? get collateralLogo;
  @JsonKey(name: 'balance')
  String? get balance;
  @JsonKey(name: 'hair_cut')
  String? get hairCut;
  @JsonKey(name: 'trade_pair_count')
  int? get tradePairCount;
  @JsonKey(name: 'max_hold_volume')
  String? get maxHoldVolume;
  @JsonKey(name: 'trader_max_hold_volume')
  String? get traderMaxHoldVolume;

  /// Create a copy of CollateralListItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CollateralListItemCopyWith<CollateralListItem> get copyWith =>
      _$CollateralListItemCopyWithImpl<CollateralListItem>(
          this as CollateralListItem, _$identity);

  /// Serializes this CollateralListItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CollateralListItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.collateralLogo, collateralLogo) ||
                other.collateralLogo == collateralLogo) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.hairCut, hairCut) || other.hairCut == hairCut) &&
            (identical(other.tradePairCount, tradePairCount) ||
                other.tradePairCount == tradePairCount) &&
            (identical(other.maxHoldVolume, maxHoldVolume) ||
                other.maxHoldVolume == maxHoldVolume) &&
            (identical(other.traderMaxHoldVolume, traderMaxHoldVolume) ||
                other.traderMaxHoldVolume == traderMaxHoldVolume));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      poolId,
      coinCode,
      coinName,
      collateralLogo,
      balance,
      hairCut,
      tradePairCount,
      maxHoldVolume,
      traderMaxHoldVolume);

  @override
  String toString() {
    return 'CollateralListItem(id: $id, poolId: $poolId, coinCode: $coinCode, coinName: $coinName, collateralLogo: $collateralLogo, balance: $balance, hairCut: $hairCut, tradePairCount: $tradePairCount, maxHoldVolume: $maxHoldVolume, traderMaxHoldVolume: $traderMaxHoldVolume)';
  }
}

/// @nodoc
abstract mixin class $CollateralListItemCopyWith<$Res> {
  factory $CollateralListItemCopyWith(
          CollateralListItem value, $Res Function(CollateralListItem) _then) =
      _$CollateralListItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'pool_id') int? poolId,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'collateral_logo') String? collateralLogo,
      @JsonKey(name: 'balance') String? balance,
      @JsonKey(name: 'hair_cut') String? hairCut,
      @JsonKey(name: 'trade_pair_count') int? tradePairCount,
      @JsonKey(name: 'max_hold_volume') String? maxHoldVolume,
      @JsonKey(name: 'trader_max_hold_volume') String? traderMaxHoldVolume});
}

/// @nodoc
class _$CollateralListItemCopyWithImpl<$Res>
    implements $CollateralListItemCopyWith<$Res> {
  _$CollateralListItemCopyWithImpl(this._self, this._then);

  final CollateralListItem _self;
  final $Res Function(CollateralListItem) _then;

  /// Create a copy of CollateralListItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? poolId = freezed,
    Object? coinCode = freezed,
    Object? coinName = freezed,
    Object? collateralLogo = freezed,
    Object? balance = freezed,
    Object? hairCut = freezed,
    Object? tradePairCount = freezed,
    Object? maxHoldVolume = freezed,
    Object? traderMaxHoldVolume = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      poolId: freezed == poolId
          ? _self.poolId
          : poolId // ignore: cast_nullable_to_non_nullable
              as int?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      collateralLogo: freezed == collateralLogo
          ? _self.collateralLogo
          : collateralLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      balance: freezed == balance
          ? _self.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as String?,
      hairCut: freezed == hairCut
          ? _self.hairCut
          : hairCut // ignore: cast_nullable_to_non_nullable
              as String?,
      tradePairCount: freezed == tradePairCount
          ? _self.tradePairCount
          : tradePairCount // ignore: cast_nullable_to_non_nullable
              as int?,
      maxHoldVolume: freezed == maxHoldVolume
          ? _self.maxHoldVolume
          : maxHoldVolume // ignore: cast_nullable_to_non_nullable
              as String?,
      traderMaxHoldVolume: freezed == traderMaxHoldVolume
          ? _self.traderMaxHoldVolume
          : traderMaxHoldVolume // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CollateralListItem].
extension CollateralListItemPatterns on CollateralListItem {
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
    TResult Function(_CollateralListItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CollateralListItem() when $default != null:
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
    TResult Function(_CollateralListItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollateralListItem():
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
    TResult? Function(_CollateralListItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollateralListItem() when $default != null:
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
            @JsonKey(name: 'id') int? id,
            @JsonKey(name: 'pool_id') int? poolId,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'collateral_logo') String? collateralLogo,
            @JsonKey(name: 'balance') String? balance,
            @JsonKey(name: 'hair_cut') String? hairCut,
            @JsonKey(name: 'trade_pair_count') int? tradePairCount,
            @JsonKey(name: 'max_hold_volume') String? maxHoldVolume,
            @JsonKey(name: 'trader_max_hold_volume')
            String? traderMaxHoldVolume)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CollateralListItem() when $default != null:
        return $default(
            _that.id,
            _that.poolId,
            _that.coinCode,
            _that.coinName,
            _that.collateralLogo,
            _that.balance,
            _that.hairCut,
            _that.tradePairCount,
            _that.maxHoldVolume,
            _that.traderMaxHoldVolume);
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
            @JsonKey(name: 'id') int? id,
            @JsonKey(name: 'pool_id') int? poolId,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'collateral_logo') String? collateralLogo,
            @JsonKey(name: 'balance') String? balance,
            @JsonKey(name: 'hair_cut') String? hairCut,
            @JsonKey(name: 'trade_pair_count') int? tradePairCount,
            @JsonKey(name: 'max_hold_volume') String? maxHoldVolume,
            @JsonKey(name: 'trader_max_hold_volume')
            String? traderMaxHoldVolume)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollateralListItem():
        return $default(
            _that.id,
            _that.poolId,
            _that.coinCode,
            _that.coinName,
            _that.collateralLogo,
            _that.balance,
            _that.hairCut,
            _that.tradePairCount,
            _that.maxHoldVolume,
            _that.traderMaxHoldVolume);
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
            @JsonKey(name: 'id') int? id,
            @JsonKey(name: 'pool_id') int? poolId,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'collateral_logo') String? collateralLogo,
            @JsonKey(name: 'balance') String? balance,
            @JsonKey(name: 'hair_cut') String? hairCut,
            @JsonKey(name: 'trade_pair_count') int? tradePairCount,
            @JsonKey(name: 'max_hold_volume') String? maxHoldVolume,
            @JsonKey(name: 'trader_max_hold_volume')
            String? traderMaxHoldVolume)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CollateralListItem() when $default != null:
        return $default(
            _that.id,
            _that.poolId,
            _that.coinCode,
            _that.coinName,
            _that.collateralLogo,
            _that.balance,
            _that.hairCut,
            _that.tradePairCount,
            _that.maxHoldVolume,
            _that.traderMaxHoldVolume);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CollateralListItem implements CollateralListItem {
  const _CollateralListItem(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'pool_id') this.poolId,
      @JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'coin_name') this.coinName,
      @JsonKey(name: 'collateral_logo') this.collateralLogo,
      @JsonKey(name: 'balance') this.balance,
      @JsonKey(name: 'hair_cut') this.hairCut,
      @JsonKey(name: 'trade_pair_count') this.tradePairCount,
      @JsonKey(name: 'max_hold_volume') this.maxHoldVolume,
      @JsonKey(name: 'trader_max_hold_volume') this.traderMaxHoldVolume});
  factory _CollateralListItem.fromJson(Map<String, dynamic> json) =>
      _$CollateralListItemFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int? id;
  @override
  @JsonKey(name: 'pool_id')
  final int? poolId;
  @override
  @JsonKey(name: 'coin_code')
  final String? coinCode;
  @override
  @JsonKey(name: 'coin_name')
  final String? coinName;
  @override
  @JsonKey(name: 'collateral_logo')
  final String? collateralLogo;
  @override
  @JsonKey(name: 'balance')
  final String? balance;
  @override
  @JsonKey(name: 'hair_cut')
  final String? hairCut;
  @override
  @JsonKey(name: 'trade_pair_count')
  final int? tradePairCount;
  @override
  @JsonKey(name: 'max_hold_volume')
  final String? maxHoldVolume;
  @override
  @JsonKey(name: 'trader_max_hold_volume')
  final String? traderMaxHoldVolume;

  /// Create a copy of CollateralListItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CollateralListItemCopyWith<_CollateralListItem> get copyWith =>
      __$CollateralListItemCopyWithImpl<_CollateralListItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CollateralListItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CollateralListItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.collateralLogo, collateralLogo) ||
                other.collateralLogo == collateralLogo) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.hairCut, hairCut) || other.hairCut == hairCut) &&
            (identical(other.tradePairCount, tradePairCount) ||
                other.tradePairCount == tradePairCount) &&
            (identical(other.maxHoldVolume, maxHoldVolume) ||
                other.maxHoldVolume == maxHoldVolume) &&
            (identical(other.traderMaxHoldVolume, traderMaxHoldVolume) ||
                other.traderMaxHoldVolume == traderMaxHoldVolume));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      poolId,
      coinCode,
      coinName,
      collateralLogo,
      balance,
      hairCut,
      tradePairCount,
      maxHoldVolume,
      traderMaxHoldVolume);

  @override
  String toString() {
    return 'CollateralListItem(id: $id, poolId: $poolId, coinCode: $coinCode, coinName: $coinName, collateralLogo: $collateralLogo, balance: $balance, hairCut: $hairCut, tradePairCount: $tradePairCount, maxHoldVolume: $maxHoldVolume, traderMaxHoldVolume: $traderMaxHoldVolume)';
  }
}

/// @nodoc
abstract mixin class _$CollateralListItemCopyWith<$Res>
    implements $CollateralListItemCopyWith<$Res> {
  factory _$CollateralListItemCopyWith(
          _CollateralListItem value, $Res Function(_CollateralListItem) _then) =
      __$CollateralListItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'pool_id') int? poolId,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'collateral_logo') String? collateralLogo,
      @JsonKey(name: 'balance') String? balance,
      @JsonKey(name: 'hair_cut') String? hairCut,
      @JsonKey(name: 'trade_pair_count') int? tradePairCount,
      @JsonKey(name: 'max_hold_volume') String? maxHoldVolume,
      @JsonKey(name: 'trader_max_hold_volume') String? traderMaxHoldVolume});
}

/// @nodoc
class __$CollateralListItemCopyWithImpl<$Res>
    implements _$CollateralListItemCopyWith<$Res> {
  __$CollateralListItemCopyWithImpl(this._self, this._then);

  final _CollateralListItem _self;
  final $Res Function(_CollateralListItem) _then;

  /// Create a copy of CollateralListItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? poolId = freezed,
    Object? coinCode = freezed,
    Object? coinName = freezed,
    Object? collateralLogo = freezed,
    Object? balance = freezed,
    Object? hairCut = freezed,
    Object? tradePairCount = freezed,
    Object? maxHoldVolume = freezed,
    Object? traderMaxHoldVolume = freezed,
  }) {
    return _then(_CollateralListItem(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      poolId: freezed == poolId
          ? _self.poolId
          : poolId // ignore: cast_nullable_to_non_nullable
              as int?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      collateralLogo: freezed == collateralLogo
          ? _self.collateralLogo
          : collateralLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      balance: freezed == balance
          ? _self.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as String?,
      hairCut: freezed == hairCut
          ? _self.hairCut
          : hairCut // ignore: cast_nullable_to_non_nullable
              as String?,
      tradePairCount: freezed == tradePairCount
          ? _self.tradePairCount
          : tradePairCount // ignore: cast_nullable_to_non_nullable
              as int?,
      maxHoldVolume: freezed == maxHoldVolume
          ? _self.maxHoldVolume
          : maxHoldVolume // ignore: cast_nullable_to_non_nullable
              as String?,
      traderMaxHoldVolume: freezed == traderMaxHoldVolume
          ? _self.traderMaxHoldVolume
          : traderMaxHoldVolume // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
