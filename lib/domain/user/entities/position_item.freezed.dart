// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'position_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PositionItem {
  @JsonKey(name: 'id')
  String? get id;
  @JsonKey(name: 'pool_id')
  int? get poolId;
  @JsonKey(name: 'pair_id')
  String? get pairId;
  @JsonKey(name: 'symbol')
  String? get symbol;
  @JsonKey(name: 'pair_logo')
  String? get pairLogo;
  @JsonKey(name: 'coin_code')
  String? get coinCode;
  @JsonKey(name: 'coin_name')
  String? get coinName;
  @JsonKey(name: 'coin_logo')
  String? get coinLogo;
  @JsonKey(name: 'side')
  int? get side;
  @JsonKey(name: 'hold_size')
  String? get holdSize;
  @JsonKey(name: 'hold_av')
  String? get holdAv;
  @JsonKey(name: 'fee_mode')
  int? get feeMode;
  @JsonKey(name: 'margin_type')
  int? get marginType;
  @JsonKey(name: 'im')
  String? get im;
  @JsonKey(name: 'em')
  String? get em;
  @JsonKey(name: 'leverage')
  String? get leverage;
  @JsonKey(name: 'liq_price')
  String? get liqPrice;
  @JsonKey(name: 'tp_price')
  String? get tpPrice;
  @JsonKey(name: 'sl_price')
  String? get slPrice;
  @JsonKey(name: 'tp_size')
  String? get tpSize;
  @JsonKey(name: 'sl_size')
  String? get slSize;
  @JsonKey(name: 'fee_config')
  FeeConfig? get feeConfig;
  @JsonKey(name: 'unpnl')
  String? get unpnl;
  @JsonKey(name: 'realize_pnl')
  String? get realizePnl;
  @JsonKey(name: 'status')
  int? get status;
  @JsonKey(name: 'updated_at')
  String? get updatedAt;
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @JsonKey(name: 'account_id')
  String? get accountId;
  @JsonKey(name: 'pos_mode')
  int? get positionMode;
  @JsonKey(name: 'acc_ff')
  String? get accFundingFee;

  /// Create a copy of PositionItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PositionItemCopyWith<PositionItem> get copyWith =>
      _$PositionItemCopyWithImpl<PositionItem>(
          this as PositionItem, _$identity);

  /// Serializes this PositionItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PositionItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.pairLogo, pairLogo) ||
                other.pairLogo == pairLogo) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.coinLogo, coinLogo) ||
                other.coinLogo == coinLogo) &&
            (identical(other.side, side) || other.side == side) &&
            (identical(other.holdSize, holdSize) ||
                other.holdSize == holdSize) &&
            (identical(other.holdAv, holdAv) || other.holdAv == holdAv) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.im, im) || other.im == im) &&
            (identical(other.em, em) || other.em == em) &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.liqPrice, liqPrice) ||
                other.liqPrice == liqPrice) &&
            (identical(other.tpPrice, tpPrice) || other.tpPrice == tpPrice) &&
            (identical(other.slPrice, slPrice) || other.slPrice == slPrice) &&
            (identical(other.tpSize, tpSize) || other.tpSize == tpSize) &&
            (identical(other.slSize, slSize) || other.slSize == slSize) &&
            (identical(other.feeConfig, feeConfig) ||
                other.feeConfig == feeConfig) &&
            (identical(other.unpnl, unpnl) || other.unpnl == unpnl) &&
            (identical(other.realizePnl, realizePnl) ||
                other.realizePnl == realizePnl) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.positionMode, positionMode) ||
                other.positionMode == positionMode) &&
            (identical(other.accFundingFee, accFundingFee) ||
                other.accFundingFee == accFundingFee));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        poolId,
        pairId,
        symbol,
        pairLogo,
        coinCode,
        coinName,
        coinLogo,
        side,
        holdSize,
        holdAv,
        feeMode,
        marginType,
        im,
        em,
        leverage,
        liqPrice,
        tpPrice,
        slPrice,
        tpSize,
        slSize,
        feeConfig,
        unpnl,
        realizePnl,
        status,
        updatedAt,
        createdAt,
        accountId,
        positionMode,
        accFundingFee
      ]);

  @override
  String toString() {
    return 'PositionItem(id: $id, poolId: $poolId, pairId: $pairId, symbol: $symbol, pairLogo: $pairLogo, coinCode: $coinCode, coinName: $coinName, coinLogo: $coinLogo, side: $side, holdSize: $holdSize, holdAv: $holdAv, feeMode: $feeMode, marginType: $marginType, im: $im, em: $em, leverage: $leverage, liqPrice: $liqPrice, tpPrice: $tpPrice, slPrice: $slPrice, tpSize: $tpSize, slSize: $slSize, feeConfig: $feeConfig, unpnl: $unpnl, realizePnl: $realizePnl, status: $status, updatedAt: $updatedAt, createdAt: $createdAt, accountId: $accountId, positionMode: $positionMode, accFundingFee: $accFundingFee)';
  }
}

/// @nodoc
abstract mixin class $PositionItemCopyWith<$Res> {
  factory $PositionItemCopyWith(
          PositionItem value, $Res Function(PositionItem) _then) =
      _$PositionItemCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      @JsonKey(name: 'pool_id') int? poolId,
      @JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'symbol') String? symbol,
      @JsonKey(name: 'pair_logo') String? pairLogo,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'coin_logo') String? coinLogo,
      @JsonKey(name: 'side') int? side,
      @JsonKey(name: 'hold_size') String? holdSize,
      @JsonKey(name: 'hold_av') String? holdAv,
      @JsonKey(name: 'fee_mode') int? feeMode,
      @JsonKey(name: 'margin_type') int? marginType,
      @JsonKey(name: 'im') String? im,
      @JsonKey(name: 'em') String? em,
      @JsonKey(name: 'leverage') String? leverage,
      @JsonKey(name: 'liq_price') String? liqPrice,
      @JsonKey(name: 'tp_price') String? tpPrice,
      @JsonKey(name: 'sl_price') String? slPrice,
      @JsonKey(name: 'tp_size') String? tpSize,
      @JsonKey(name: 'sl_size') String? slSize,
      @JsonKey(name: 'fee_config') FeeConfig? feeConfig,
      @JsonKey(name: 'unpnl') String? unpnl,
      @JsonKey(name: 'realize_pnl') String? realizePnl,
      @JsonKey(name: 'status') int? status,
      @JsonKey(name: 'updated_at') String? updatedAt,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'pos_mode') int? positionMode,
      @JsonKey(name: 'acc_ff') String? accFundingFee});

  $FeeConfigCopyWith<$Res>? get feeConfig;
}

/// @nodoc
class _$PositionItemCopyWithImpl<$Res> implements $PositionItemCopyWith<$Res> {
  _$PositionItemCopyWithImpl(this._self, this._then);

  final PositionItem _self;
  final $Res Function(PositionItem) _then;

  /// Create a copy of PositionItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? poolId = freezed,
    Object? pairId = freezed,
    Object? symbol = freezed,
    Object? pairLogo = freezed,
    Object? coinCode = freezed,
    Object? coinName = freezed,
    Object? coinLogo = freezed,
    Object? side = freezed,
    Object? holdSize = freezed,
    Object? holdAv = freezed,
    Object? feeMode = freezed,
    Object? marginType = freezed,
    Object? im = freezed,
    Object? em = freezed,
    Object? leverage = freezed,
    Object? liqPrice = freezed,
    Object? tpPrice = freezed,
    Object? slPrice = freezed,
    Object? tpSize = freezed,
    Object? slSize = freezed,
    Object? feeConfig = freezed,
    Object? unpnl = freezed,
    Object? realizePnl = freezed,
    Object? status = freezed,
    Object? updatedAt = freezed,
    Object? createdAt = freezed,
    Object? accountId = freezed,
    Object? positionMode = freezed,
    Object? accFundingFee = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      poolId: freezed == poolId
          ? _self.poolId
          : poolId // ignore: cast_nullable_to_non_nullable
              as int?,
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      symbol: freezed == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String?,
      pairLogo: freezed == pairLogo
          ? _self.pairLogo
          : pairLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      coinLogo: freezed == coinLogo
          ? _self.coinLogo
          : coinLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      side: freezed == side
          ? _self.side
          : side // ignore: cast_nullable_to_non_nullable
              as int?,
      holdSize: freezed == holdSize
          ? _self.holdSize
          : holdSize // ignore: cast_nullable_to_non_nullable
              as String?,
      holdAv: freezed == holdAv
          ? _self.holdAv
          : holdAv // ignore: cast_nullable_to_non_nullable
              as String?,
      feeMode: freezed == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as int?,
      marginType: freezed == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int?,
      im: freezed == im
          ? _self.im
          : im // ignore: cast_nullable_to_non_nullable
              as String?,
      em: freezed == em
          ? _self.em
          : em // ignore: cast_nullable_to_non_nullable
              as String?,
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as String?,
      liqPrice: freezed == liqPrice
          ? _self.liqPrice
          : liqPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      tpPrice: freezed == tpPrice
          ? _self.tpPrice
          : tpPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      slPrice: freezed == slPrice
          ? _self.slPrice
          : slPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      tpSize: freezed == tpSize
          ? _self.tpSize
          : tpSize // ignore: cast_nullable_to_non_nullable
              as String?,
      slSize: freezed == slSize
          ? _self.slSize
          : slSize // ignore: cast_nullable_to_non_nullable
              as String?,
      feeConfig: freezed == feeConfig
          ? _self.feeConfig
          : feeConfig // ignore: cast_nullable_to_non_nullable
              as FeeConfig?,
      unpnl: freezed == unpnl
          ? _self.unpnl
          : unpnl // ignore: cast_nullable_to_non_nullable
              as String?,
      realizePnl: freezed == realizePnl
          ? _self.realizePnl
          : realizePnl // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      positionMode: freezed == positionMode
          ? _self.positionMode
          : positionMode // ignore: cast_nullable_to_non_nullable
              as int?,
      accFundingFee: freezed == accFundingFee
          ? _self.accFundingFee
          : accFundingFee // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of PositionItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FeeConfigCopyWith<$Res>? get feeConfig {
    if (_self.feeConfig == null) {
      return null;
    }

    return $FeeConfigCopyWith<$Res>(_self.feeConfig!, (value) {
      return _then(_self.copyWith(feeConfig: value));
    });
  }
}

/// Adds pattern-matching-related methods to [PositionItem].
extension PositionItemPatterns on PositionItem {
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
    TResult Function(_PositionItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PositionItem() when $default != null:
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
    TResult Function(_PositionItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionItem():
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
    TResult? Function(_PositionItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionItem() when $default != null:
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
            @JsonKey(name: 'pool_id') int? poolId,
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'symbol') String? symbol,
            @JsonKey(name: 'pair_logo') String? pairLogo,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'coin_logo') String? coinLogo,
            @JsonKey(name: 'side') int? side,
            @JsonKey(name: 'hold_size') String? holdSize,
            @JsonKey(name: 'hold_av') String? holdAv,
            @JsonKey(name: 'fee_mode') int? feeMode,
            @JsonKey(name: 'margin_type') int? marginType,
            @JsonKey(name: 'im') String? im,
            @JsonKey(name: 'em') String? em,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'liq_price') String? liqPrice,
            @JsonKey(name: 'tp_price') String? tpPrice,
            @JsonKey(name: 'sl_price') String? slPrice,
            @JsonKey(name: 'tp_size') String? tpSize,
            @JsonKey(name: 'sl_size') String? slSize,
            @JsonKey(name: 'fee_config') FeeConfig? feeConfig,
            @JsonKey(name: 'unpnl') String? unpnl,
            @JsonKey(name: 'realize_pnl') String? realizePnl,
            @JsonKey(name: 'status') int? status,
            @JsonKey(name: 'updated_at') String? updatedAt,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'pos_mode') int? positionMode,
            @JsonKey(name: 'acc_ff') String? accFundingFee)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PositionItem() when $default != null:
        return $default(
            _that.id,
            _that.poolId,
            _that.pairId,
            _that.symbol,
            _that.pairLogo,
            _that.coinCode,
            _that.coinName,
            _that.coinLogo,
            _that.side,
            _that.holdSize,
            _that.holdAv,
            _that.feeMode,
            _that.marginType,
            _that.im,
            _that.em,
            _that.leverage,
            _that.liqPrice,
            _that.tpPrice,
            _that.slPrice,
            _that.tpSize,
            _that.slSize,
            _that.feeConfig,
            _that.unpnl,
            _that.realizePnl,
            _that.status,
            _that.updatedAt,
            _that.createdAt,
            _that.accountId,
            _that.positionMode,
            _that.accFundingFee);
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
            @JsonKey(name: 'pool_id') int? poolId,
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'symbol') String? symbol,
            @JsonKey(name: 'pair_logo') String? pairLogo,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'coin_logo') String? coinLogo,
            @JsonKey(name: 'side') int? side,
            @JsonKey(name: 'hold_size') String? holdSize,
            @JsonKey(name: 'hold_av') String? holdAv,
            @JsonKey(name: 'fee_mode') int? feeMode,
            @JsonKey(name: 'margin_type') int? marginType,
            @JsonKey(name: 'im') String? im,
            @JsonKey(name: 'em') String? em,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'liq_price') String? liqPrice,
            @JsonKey(name: 'tp_price') String? tpPrice,
            @JsonKey(name: 'sl_price') String? slPrice,
            @JsonKey(name: 'tp_size') String? tpSize,
            @JsonKey(name: 'sl_size') String? slSize,
            @JsonKey(name: 'fee_config') FeeConfig? feeConfig,
            @JsonKey(name: 'unpnl') String? unpnl,
            @JsonKey(name: 'realize_pnl') String? realizePnl,
            @JsonKey(name: 'status') int? status,
            @JsonKey(name: 'updated_at') String? updatedAt,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'pos_mode') int? positionMode,
            @JsonKey(name: 'acc_ff') String? accFundingFee)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionItem():
        return $default(
            _that.id,
            _that.poolId,
            _that.pairId,
            _that.symbol,
            _that.pairLogo,
            _that.coinCode,
            _that.coinName,
            _that.coinLogo,
            _that.side,
            _that.holdSize,
            _that.holdAv,
            _that.feeMode,
            _that.marginType,
            _that.im,
            _that.em,
            _that.leverage,
            _that.liqPrice,
            _that.tpPrice,
            _that.slPrice,
            _that.tpSize,
            _that.slSize,
            _that.feeConfig,
            _that.unpnl,
            _that.realizePnl,
            _that.status,
            _that.updatedAt,
            _that.createdAt,
            _that.accountId,
            _that.positionMode,
            _that.accFundingFee);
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
            @JsonKey(name: 'pool_id') int? poolId,
            @JsonKey(name: 'pair_id') String? pairId,
            @JsonKey(name: 'symbol') String? symbol,
            @JsonKey(name: 'pair_logo') String? pairLogo,
            @JsonKey(name: 'coin_code') String? coinCode,
            @JsonKey(name: 'coin_name') String? coinName,
            @JsonKey(name: 'coin_logo') String? coinLogo,
            @JsonKey(name: 'side') int? side,
            @JsonKey(name: 'hold_size') String? holdSize,
            @JsonKey(name: 'hold_av') String? holdAv,
            @JsonKey(name: 'fee_mode') int? feeMode,
            @JsonKey(name: 'margin_type') int? marginType,
            @JsonKey(name: 'im') String? im,
            @JsonKey(name: 'em') String? em,
            @JsonKey(name: 'leverage') String? leverage,
            @JsonKey(name: 'liq_price') String? liqPrice,
            @JsonKey(name: 'tp_price') String? tpPrice,
            @JsonKey(name: 'sl_price') String? slPrice,
            @JsonKey(name: 'tp_size') String? tpSize,
            @JsonKey(name: 'sl_size') String? slSize,
            @JsonKey(name: 'fee_config') FeeConfig? feeConfig,
            @JsonKey(name: 'unpnl') String? unpnl,
            @JsonKey(name: 'realize_pnl') String? realizePnl,
            @JsonKey(name: 'status') int? status,
            @JsonKey(name: 'updated_at') String? updatedAt,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'account_id') String? accountId,
            @JsonKey(name: 'pos_mode') int? positionMode,
            @JsonKey(name: 'acc_ff') String? accFundingFee)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PositionItem() when $default != null:
        return $default(
            _that.id,
            _that.poolId,
            _that.pairId,
            _that.symbol,
            _that.pairLogo,
            _that.coinCode,
            _that.coinName,
            _that.coinLogo,
            _that.side,
            _that.holdSize,
            _that.holdAv,
            _that.feeMode,
            _that.marginType,
            _that.im,
            _that.em,
            _that.leverage,
            _that.liqPrice,
            _that.tpPrice,
            _that.slPrice,
            _that.tpSize,
            _that.slSize,
            _that.feeConfig,
            _that.unpnl,
            _that.realizePnl,
            _that.status,
            _that.updatedAt,
            _that.createdAt,
            _that.accountId,
            _that.positionMode,
            _that.accFundingFee);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PositionItem extends PositionItem {
  const _PositionItem(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'pool_id') this.poolId,
      @JsonKey(name: 'pair_id') this.pairId,
      @JsonKey(name: 'symbol') this.symbol,
      @JsonKey(name: 'pair_logo') this.pairLogo,
      @JsonKey(name: 'coin_code') this.coinCode,
      @JsonKey(name: 'coin_name') this.coinName,
      @JsonKey(name: 'coin_logo') this.coinLogo,
      @JsonKey(name: 'side') this.side,
      @JsonKey(name: 'hold_size') this.holdSize,
      @JsonKey(name: 'hold_av') this.holdAv,
      @JsonKey(name: 'fee_mode') this.feeMode,
      @JsonKey(name: 'margin_type') this.marginType,
      @JsonKey(name: 'im') this.im,
      @JsonKey(name: 'em') this.em,
      @JsonKey(name: 'leverage') this.leverage,
      @JsonKey(name: 'liq_price') this.liqPrice,
      @JsonKey(name: 'tp_price') this.tpPrice,
      @JsonKey(name: 'sl_price') this.slPrice,
      @JsonKey(name: 'tp_size') this.tpSize,
      @JsonKey(name: 'sl_size') this.slSize,
      @JsonKey(name: 'fee_config') this.feeConfig,
      @JsonKey(name: 'unpnl') this.unpnl,
      @JsonKey(name: 'realize_pnl') this.realizePnl,
      @JsonKey(name: 'status') this.status,
      @JsonKey(name: 'updated_at') this.updatedAt,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'account_id') this.accountId,
      @JsonKey(name: 'pos_mode') this.positionMode,
      @JsonKey(name: 'acc_ff') this.accFundingFee})
      : super._();
  factory _PositionItem.fromJson(Map<String, dynamic> json) =>
      _$PositionItemFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  @JsonKey(name: 'pool_id')
  final int? poolId;
  @override
  @JsonKey(name: 'pair_id')
  final String? pairId;
  @override
  @JsonKey(name: 'symbol')
  final String? symbol;
  @override
  @JsonKey(name: 'pair_logo')
  final String? pairLogo;
  @override
  @JsonKey(name: 'coin_code')
  final String? coinCode;
  @override
  @JsonKey(name: 'coin_name')
  final String? coinName;
  @override
  @JsonKey(name: 'coin_logo')
  final String? coinLogo;
  @override
  @JsonKey(name: 'side')
  final int? side;
  @override
  @JsonKey(name: 'hold_size')
  final String? holdSize;
  @override
  @JsonKey(name: 'hold_av')
  final String? holdAv;
  @override
  @JsonKey(name: 'fee_mode')
  final int? feeMode;
  @override
  @JsonKey(name: 'margin_type')
  final int? marginType;
  @override
  @JsonKey(name: 'im')
  final String? im;
  @override
  @JsonKey(name: 'em')
  final String? em;
  @override
  @JsonKey(name: 'leverage')
  final String? leverage;
  @override
  @JsonKey(name: 'liq_price')
  final String? liqPrice;
  @override
  @JsonKey(name: 'tp_price')
  final String? tpPrice;
  @override
  @JsonKey(name: 'sl_price')
  final String? slPrice;
  @override
  @JsonKey(name: 'tp_size')
  final String? tpSize;
  @override
  @JsonKey(name: 'sl_size')
  final String? slSize;
  @override
  @JsonKey(name: 'fee_config')
  final FeeConfig? feeConfig;
  @override
  @JsonKey(name: 'unpnl')
  final String? unpnl;
  @override
  @JsonKey(name: 'realize_pnl')
  final String? realizePnl;
  @override
  @JsonKey(name: 'status')
  final int? status;
  @override
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'account_id')
  final String? accountId;
  @override
  @JsonKey(name: 'pos_mode')
  final int? positionMode;
  @override
  @JsonKey(name: 'acc_ff')
  final String? accFundingFee;

  /// Create a copy of PositionItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PositionItemCopyWith<_PositionItem> get copyWith =>
      __$PositionItemCopyWithImpl<_PositionItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PositionItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PositionItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.poolId, poolId) || other.poolId == poolId) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.symbol, symbol) || other.symbol == symbol) &&
            (identical(other.pairLogo, pairLogo) ||
                other.pairLogo == pairLogo) &&
            (identical(other.coinCode, coinCode) ||
                other.coinCode == coinCode) &&
            (identical(other.coinName, coinName) ||
                other.coinName == coinName) &&
            (identical(other.coinLogo, coinLogo) ||
                other.coinLogo == coinLogo) &&
            (identical(other.side, side) || other.side == side) &&
            (identical(other.holdSize, holdSize) ||
                other.holdSize == holdSize) &&
            (identical(other.holdAv, holdAv) || other.holdAv == holdAv) &&
            (identical(other.feeMode, feeMode) || other.feeMode == feeMode) &&
            (identical(other.marginType, marginType) ||
                other.marginType == marginType) &&
            (identical(other.im, im) || other.im == im) &&
            (identical(other.em, em) || other.em == em) &&
            (identical(other.leverage, leverage) ||
                other.leverage == leverage) &&
            (identical(other.liqPrice, liqPrice) ||
                other.liqPrice == liqPrice) &&
            (identical(other.tpPrice, tpPrice) || other.tpPrice == tpPrice) &&
            (identical(other.slPrice, slPrice) || other.slPrice == slPrice) &&
            (identical(other.tpSize, tpSize) || other.tpSize == tpSize) &&
            (identical(other.slSize, slSize) || other.slSize == slSize) &&
            (identical(other.feeConfig, feeConfig) ||
                other.feeConfig == feeConfig) &&
            (identical(other.unpnl, unpnl) || other.unpnl == unpnl) &&
            (identical(other.realizePnl, realizePnl) ||
                other.realizePnl == realizePnl) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.accountId, accountId) ||
                other.accountId == accountId) &&
            (identical(other.positionMode, positionMode) ||
                other.positionMode == positionMode) &&
            (identical(other.accFundingFee, accFundingFee) ||
                other.accFundingFee == accFundingFee));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        poolId,
        pairId,
        symbol,
        pairLogo,
        coinCode,
        coinName,
        coinLogo,
        side,
        holdSize,
        holdAv,
        feeMode,
        marginType,
        im,
        em,
        leverage,
        liqPrice,
        tpPrice,
        slPrice,
        tpSize,
        slSize,
        feeConfig,
        unpnl,
        realizePnl,
        status,
        updatedAt,
        createdAt,
        accountId,
        positionMode,
        accFundingFee
      ]);

  @override
  String toString() {
    return 'PositionItem(id: $id, poolId: $poolId, pairId: $pairId, symbol: $symbol, pairLogo: $pairLogo, coinCode: $coinCode, coinName: $coinName, coinLogo: $coinLogo, side: $side, holdSize: $holdSize, holdAv: $holdAv, feeMode: $feeMode, marginType: $marginType, im: $im, em: $em, leverage: $leverage, liqPrice: $liqPrice, tpPrice: $tpPrice, slPrice: $slPrice, tpSize: $tpSize, slSize: $slSize, feeConfig: $feeConfig, unpnl: $unpnl, realizePnl: $realizePnl, status: $status, updatedAt: $updatedAt, createdAt: $createdAt, accountId: $accountId, positionMode: $positionMode, accFundingFee: $accFundingFee)';
  }
}

/// @nodoc
abstract mixin class _$PositionItemCopyWith<$Res>
    implements $PositionItemCopyWith<$Res> {
  factory _$PositionItemCopyWith(
          _PositionItem value, $Res Function(_PositionItem) _then) =
      __$PositionItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String? id,
      @JsonKey(name: 'pool_id') int? poolId,
      @JsonKey(name: 'pair_id') String? pairId,
      @JsonKey(name: 'symbol') String? symbol,
      @JsonKey(name: 'pair_logo') String? pairLogo,
      @JsonKey(name: 'coin_code') String? coinCode,
      @JsonKey(name: 'coin_name') String? coinName,
      @JsonKey(name: 'coin_logo') String? coinLogo,
      @JsonKey(name: 'side') int? side,
      @JsonKey(name: 'hold_size') String? holdSize,
      @JsonKey(name: 'hold_av') String? holdAv,
      @JsonKey(name: 'fee_mode') int? feeMode,
      @JsonKey(name: 'margin_type') int? marginType,
      @JsonKey(name: 'im') String? im,
      @JsonKey(name: 'em') String? em,
      @JsonKey(name: 'leverage') String? leverage,
      @JsonKey(name: 'liq_price') String? liqPrice,
      @JsonKey(name: 'tp_price') String? tpPrice,
      @JsonKey(name: 'sl_price') String? slPrice,
      @JsonKey(name: 'tp_size') String? tpSize,
      @JsonKey(name: 'sl_size') String? slSize,
      @JsonKey(name: 'fee_config') FeeConfig? feeConfig,
      @JsonKey(name: 'unpnl') String? unpnl,
      @JsonKey(name: 'realize_pnl') String? realizePnl,
      @JsonKey(name: 'status') int? status,
      @JsonKey(name: 'updated_at') String? updatedAt,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'account_id') String? accountId,
      @JsonKey(name: 'pos_mode') int? positionMode,
      @JsonKey(name: 'acc_ff') String? accFundingFee});

  @override
  $FeeConfigCopyWith<$Res>? get feeConfig;
}

/// @nodoc
class __$PositionItemCopyWithImpl<$Res>
    implements _$PositionItemCopyWith<$Res> {
  __$PositionItemCopyWithImpl(this._self, this._then);

  final _PositionItem _self;
  final $Res Function(_PositionItem) _then;

  /// Create a copy of PositionItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? poolId = freezed,
    Object? pairId = freezed,
    Object? symbol = freezed,
    Object? pairLogo = freezed,
    Object? coinCode = freezed,
    Object? coinName = freezed,
    Object? coinLogo = freezed,
    Object? side = freezed,
    Object? holdSize = freezed,
    Object? holdAv = freezed,
    Object? feeMode = freezed,
    Object? marginType = freezed,
    Object? im = freezed,
    Object? em = freezed,
    Object? leverage = freezed,
    Object? liqPrice = freezed,
    Object? tpPrice = freezed,
    Object? slPrice = freezed,
    Object? tpSize = freezed,
    Object? slSize = freezed,
    Object? feeConfig = freezed,
    Object? unpnl = freezed,
    Object? realizePnl = freezed,
    Object? status = freezed,
    Object? updatedAt = freezed,
    Object? createdAt = freezed,
    Object? accountId = freezed,
    Object? positionMode = freezed,
    Object? accFundingFee = freezed,
  }) {
    return _then(_PositionItem(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      poolId: freezed == poolId
          ? _self.poolId
          : poolId // ignore: cast_nullable_to_non_nullable
              as int?,
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as String?,
      symbol: freezed == symbol
          ? _self.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String?,
      pairLogo: freezed == pairLogo
          ? _self.pairLogo
          : pairLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      coinCode: freezed == coinCode
          ? _self.coinCode
          : coinCode // ignore: cast_nullable_to_non_nullable
              as String?,
      coinName: freezed == coinName
          ? _self.coinName
          : coinName // ignore: cast_nullable_to_non_nullable
              as String?,
      coinLogo: freezed == coinLogo
          ? _self.coinLogo
          : coinLogo // ignore: cast_nullable_to_non_nullable
              as String?,
      side: freezed == side
          ? _self.side
          : side // ignore: cast_nullable_to_non_nullable
              as int?,
      holdSize: freezed == holdSize
          ? _self.holdSize
          : holdSize // ignore: cast_nullable_to_non_nullable
              as String?,
      holdAv: freezed == holdAv
          ? _self.holdAv
          : holdAv // ignore: cast_nullable_to_non_nullable
              as String?,
      feeMode: freezed == feeMode
          ? _self.feeMode
          : feeMode // ignore: cast_nullable_to_non_nullable
              as int?,
      marginType: freezed == marginType
          ? _self.marginType
          : marginType // ignore: cast_nullable_to_non_nullable
              as int?,
      im: freezed == im
          ? _self.im
          : im // ignore: cast_nullable_to_non_nullable
              as String?,
      em: freezed == em
          ? _self.em
          : em // ignore: cast_nullable_to_non_nullable
              as String?,
      leverage: freezed == leverage
          ? _self.leverage
          : leverage // ignore: cast_nullable_to_non_nullable
              as String?,
      liqPrice: freezed == liqPrice
          ? _self.liqPrice
          : liqPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      tpPrice: freezed == tpPrice
          ? _self.tpPrice
          : tpPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      slPrice: freezed == slPrice
          ? _self.slPrice
          : slPrice // ignore: cast_nullable_to_non_nullable
              as String?,
      tpSize: freezed == tpSize
          ? _self.tpSize
          : tpSize // ignore: cast_nullable_to_non_nullable
              as String?,
      slSize: freezed == slSize
          ? _self.slSize
          : slSize // ignore: cast_nullable_to_non_nullable
              as String?,
      feeConfig: freezed == feeConfig
          ? _self.feeConfig
          : feeConfig // ignore: cast_nullable_to_non_nullable
              as FeeConfig?,
      unpnl: freezed == unpnl
          ? _self.unpnl
          : unpnl // ignore: cast_nullable_to_non_nullable
              as String?,
      realizePnl: freezed == realizePnl
          ? _self.realizePnl
          : realizePnl // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      accountId: freezed == accountId
          ? _self.accountId
          : accountId // ignore: cast_nullable_to_non_nullable
              as String?,
      positionMode: freezed == positionMode
          ? _self.positionMode
          : positionMode // ignore: cast_nullable_to_non_nullable
              as int?,
      accFundingFee: freezed == accFundingFee
          ? _self.accFundingFee
          : accFundingFee // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }

  /// Create a copy of PositionItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FeeConfigCopyWith<$Res>? get feeConfig {
    if (_self.feeConfig == null) {
      return null;
    }

    return $FeeConfigCopyWith<$Res>(_self.feeConfig!, (value) {
      return _then(_self.copyWith(feeConfig: value));
    });
  }
}

/// @nodoc
mixin _$FeeConfig {
  @JsonKey(name: 'base_fee_rate')
  String? get baseFeeRate;
  @JsonKey(name: 'rate_multi')
  String? get rateMulti;
  @JsonKey(name: 'rate_exp')
  String? get rateExp;
  @JsonKey(name: 'pos_multi')
  String? get posMulti;
  @JsonKey(name: 'pnl_base_rate')
  String? get pnlBaseRate;
  @JsonKey(name: 'max_order_size')
  String? get maxOrderSize;
  @JsonKey(name: 'max_slippage')
  String? get maxSlippage;
  @JsonKey(name: 'buffer_rate')
  String? get bufferRate;
  @JsonKey(name: 'price_factor')
  String? get priceFactor;
  @JsonKey(name: 'hair_cut')
  String? get hairCut;

  /// Create a copy of FeeConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $FeeConfigCopyWith<FeeConfig> get copyWith =>
      _$FeeConfigCopyWithImpl<FeeConfig>(this as FeeConfig, _$identity);

  /// Serializes this FeeConfig to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FeeConfig &&
            (identical(other.baseFeeRate, baseFeeRate) ||
                other.baseFeeRate == baseFeeRate) &&
            (identical(other.rateMulti, rateMulti) ||
                other.rateMulti == rateMulti) &&
            (identical(other.rateExp, rateExp) || other.rateExp == rateExp) &&
            (identical(other.posMulti, posMulti) ||
                other.posMulti == posMulti) &&
            (identical(other.pnlBaseRate, pnlBaseRate) ||
                other.pnlBaseRate == pnlBaseRate) &&
            (identical(other.maxOrderSize, maxOrderSize) ||
                other.maxOrderSize == maxOrderSize) &&
            (identical(other.maxSlippage, maxSlippage) ||
                other.maxSlippage == maxSlippage) &&
            (identical(other.bufferRate, bufferRate) ||
                other.bufferRate == bufferRate) &&
            (identical(other.priceFactor, priceFactor) ||
                other.priceFactor == priceFactor) &&
            (identical(other.hairCut, hairCut) || other.hairCut == hairCut));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      baseFeeRate,
      rateMulti,
      rateExp,
      posMulti,
      pnlBaseRate,
      maxOrderSize,
      maxSlippage,
      bufferRate,
      priceFactor,
      hairCut);

  @override
  String toString() {
    return 'FeeConfig(baseFeeRate: $baseFeeRate, rateMulti: $rateMulti, rateExp: $rateExp, posMulti: $posMulti, pnlBaseRate: $pnlBaseRate, maxOrderSize: $maxOrderSize, maxSlippage: $maxSlippage, bufferRate: $bufferRate, priceFactor: $priceFactor, hairCut: $hairCut)';
  }
}

/// @nodoc
abstract mixin class $FeeConfigCopyWith<$Res> {
  factory $FeeConfigCopyWith(FeeConfig value, $Res Function(FeeConfig) _then) =
      _$FeeConfigCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'base_fee_rate') String? baseFeeRate,
      @JsonKey(name: 'rate_multi') String? rateMulti,
      @JsonKey(name: 'rate_exp') String? rateExp,
      @JsonKey(name: 'pos_multi') String? posMulti,
      @JsonKey(name: 'pnl_base_rate') String? pnlBaseRate,
      @JsonKey(name: 'max_order_size') String? maxOrderSize,
      @JsonKey(name: 'max_slippage') String? maxSlippage,
      @JsonKey(name: 'buffer_rate') String? bufferRate,
      @JsonKey(name: 'price_factor') String? priceFactor,
      @JsonKey(name: 'hair_cut') String? hairCut});
}

/// @nodoc
class _$FeeConfigCopyWithImpl<$Res> implements $FeeConfigCopyWith<$Res> {
  _$FeeConfigCopyWithImpl(this._self, this._then);

  final FeeConfig _self;
  final $Res Function(FeeConfig) _then;

  /// Create a copy of FeeConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseFeeRate = freezed,
    Object? rateMulti = freezed,
    Object? rateExp = freezed,
    Object? posMulti = freezed,
    Object? pnlBaseRate = freezed,
    Object? maxOrderSize = freezed,
    Object? maxSlippage = freezed,
    Object? bufferRate = freezed,
    Object? priceFactor = freezed,
    Object? hairCut = freezed,
  }) {
    return _then(_self.copyWith(
      baseFeeRate: freezed == baseFeeRate
          ? _self.baseFeeRate
          : baseFeeRate // ignore: cast_nullable_to_non_nullable
              as String?,
      rateMulti: freezed == rateMulti
          ? _self.rateMulti
          : rateMulti // ignore: cast_nullable_to_non_nullable
              as String?,
      rateExp: freezed == rateExp
          ? _self.rateExp
          : rateExp // ignore: cast_nullable_to_non_nullable
              as String?,
      posMulti: freezed == posMulti
          ? _self.posMulti
          : posMulti // ignore: cast_nullable_to_non_nullable
              as String?,
      pnlBaseRate: freezed == pnlBaseRate
          ? _self.pnlBaseRate
          : pnlBaseRate // ignore: cast_nullable_to_non_nullable
              as String?,
      maxOrderSize: freezed == maxOrderSize
          ? _self.maxOrderSize
          : maxOrderSize // ignore: cast_nullable_to_non_nullable
              as String?,
      maxSlippage: freezed == maxSlippage
          ? _self.maxSlippage
          : maxSlippage // ignore: cast_nullable_to_non_nullable
              as String?,
      bufferRate: freezed == bufferRate
          ? _self.bufferRate
          : bufferRate // ignore: cast_nullable_to_non_nullable
              as String?,
      priceFactor: freezed == priceFactor
          ? _self.priceFactor
          : priceFactor // ignore: cast_nullable_to_non_nullable
              as String?,
      hairCut: freezed == hairCut
          ? _self.hairCut
          : hairCut // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [FeeConfig].
extension FeeConfigPatterns on FeeConfig {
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
    TResult Function(_FeeConfig value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FeeConfig() when $default != null:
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
    TResult Function(_FeeConfig value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FeeConfig():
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
    TResult? Function(_FeeConfig value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FeeConfig() when $default != null:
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
            @JsonKey(name: 'base_fee_rate') String? baseFeeRate,
            @JsonKey(name: 'rate_multi') String? rateMulti,
            @JsonKey(name: 'rate_exp') String? rateExp,
            @JsonKey(name: 'pos_multi') String? posMulti,
            @JsonKey(name: 'pnl_base_rate') String? pnlBaseRate,
            @JsonKey(name: 'max_order_size') String? maxOrderSize,
            @JsonKey(name: 'max_slippage') String? maxSlippage,
            @JsonKey(name: 'buffer_rate') String? bufferRate,
            @JsonKey(name: 'price_factor') String? priceFactor,
            @JsonKey(name: 'hair_cut') String? hairCut)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _FeeConfig() when $default != null:
        return $default(
            _that.baseFeeRate,
            _that.rateMulti,
            _that.rateExp,
            _that.posMulti,
            _that.pnlBaseRate,
            _that.maxOrderSize,
            _that.maxSlippage,
            _that.bufferRate,
            _that.priceFactor,
            _that.hairCut);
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
            @JsonKey(name: 'base_fee_rate') String? baseFeeRate,
            @JsonKey(name: 'rate_multi') String? rateMulti,
            @JsonKey(name: 'rate_exp') String? rateExp,
            @JsonKey(name: 'pos_multi') String? posMulti,
            @JsonKey(name: 'pnl_base_rate') String? pnlBaseRate,
            @JsonKey(name: 'max_order_size') String? maxOrderSize,
            @JsonKey(name: 'max_slippage') String? maxSlippage,
            @JsonKey(name: 'buffer_rate') String? bufferRate,
            @JsonKey(name: 'price_factor') String? priceFactor,
            @JsonKey(name: 'hair_cut') String? hairCut)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FeeConfig():
        return $default(
            _that.baseFeeRate,
            _that.rateMulti,
            _that.rateExp,
            _that.posMulti,
            _that.pnlBaseRate,
            _that.maxOrderSize,
            _that.maxSlippage,
            _that.bufferRate,
            _that.priceFactor,
            _that.hairCut);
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
            @JsonKey(name: 'base_fee_rate') String? baseFeeRate,
            @JsonKey(name: 'rate_multi') String? rateMulti,
            @JsonKey(name: 'rate_exp') String? rateExp,
            @JsonKey(name: 'pos_multi') String? posMulti,
            @JsonKey(name: 'pnl_base_rate') String? pnlBaseRate,
            @JsonKey(name: 'max_order_size') String? maxOrderSize,
            @JsonKey(name: 'max_slippage') String? maxSlippage,
            @JsonKey(name: 'buffer_rate') String? bufferRate,
            @JsonKey(name: 'price_factor') String? priceFactor,
            @JsonKey(name: 'hair_cut') String? hairCut)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _FeeConfig() when $default != null:
        return $default(
            _that.baseFeeRate,
            _that.rateMulti,
            _that.rateExp,
            _that.posMulti,
            _that.pnlBaseRate,
            _that.maxOrderSize,
            _that.maxSlippage,
            _that.bufferRate,
            _that.priceFactor,
            _that.hairCut);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _FeeConfig implements FeeConfig {
  const _FeeConfig(
      {@JsonKey(name: 'base_fee_rate') this.baseFeeRate,
      @JsonKey(name: 'rate_multi') this.rateMulti,
      @JsonKey(name: 'rate_exp') this.rateExp,
      @JsonKey(name: 'pos_multi') this.posMulti,
      @JsonKey(name: 'pnl_base_rate') this.pnlBaseRate,
      @JsonKey(name: 'max_order_size') this.maxOrderSize,
      @JsonKey(name: 'max_slippage') this.maxSlippage,
      @JsonKey(name: 'buffer_rate') this.bufferRate,
      @JsonKey(name: 'price_factor') this.priceFactor,
      @JsonKey(name: 'hair_cut') this.hairCut});
  factory _FeeConfig.fromJson(Map<String, dynamic> json) =>
      _$FeeConfigFromJson(json);

  @override
  @JsonKey(name: 'base_fee_rate')
  final String? baseFeeRate;
  @override
  @JsonKey(name: 'rate_multi')
  final String? rateMulti;
  @override
  @JsonKey(name: 'rate_exp')
  final String? rateExp;
  @override
  @JsonKey(name: 'pos_multi')
  final String? posMulti;
  @override
  @JsonKey(name: 'pnl_base_rate')
  final String? pnlBaseRate;
  @override
  @JsonKey(name: 'max_order_size')
  final String? maxOrderSize;
  @override
  @JsonKey(name: 'max_slippage')
  final String? maxSlippage;
  @override
  @JsonKey(name: 'buffer_rate')
  final String? bufferRate;
  @override
  @JsonKey(name: 'price_factor')
  final String? priceFactor;
  @override
  @JsonKey(name: 'hair_cut')
  final String? hairCut;

  /// Create a copy of FeeConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$FeeConfigCopyWith<_FeeConfig> get copyWith =>
      __$FeeConfigCopyWithImpl<_FeeConfig>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$FeeConfigToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _FeeConfig &&
            (identical(other.baseFeeRate, baseFeeRate) ||
                other.baseFeeRate == baseFeeRate) &&
            (identical(other.rateMulti, rateMulti) ||
                other.rateMulti == rateMulti) &&
            (identical(other.rateExp, rateExp) || other.rateExp == rateExp) &&
            (identical(other.posMulti, posMulti) ||
                other.posMulti == posMulti) &&
            (identical(other.pnlBaseRate, pnlBaseRate) ||
                other.pnlBaseRate == pnlBaseRate) &&
            (identical(other.maxOrderSize, maxOrderSize) ||
                other.maxOrderSize == maxOrderSize) &&
            (identical(other.maxSlippage, maxSlippage) ||
                other.maxSlippage == maxSlippage) &&
            (identical(other.bufferRate, bufferRate) ||
                other.bufferRate == bufferRate) &&
            (identical(other.priceFactor, priceFactor) ||
                other.priceFactor == priceFactor) &&
            (identical(other.hairCut, hairCut) || other.hairCut == hairCut));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      baseFeeRate,
      rateMulti,
      rateExp,
      posMulti,
      pnlBaseRate,
      maxOrderSize,
      maxSlippage,
      bufferRate,
      priceFactor,
      hairCut);

  @override
  String toString() {
    return 'FeeConfig(baseFeeRate: $baseFeeRate, rateMulti: $rateMulti, rateExp: $rateExp, posMulti: $posMulti, pnlBaseRate: $pnlBaseRate, maxOrderSize: $maxOrderSize, maxSlippage: $maxSlippage, bufferRate: $bufferRate, priceFactor: $priceFactor, hairCut: $hairCut)';
  }
}

/// @nodoc
abstract mixin class _$FeeConfigCopyWith<$Res>
    implements $FeeConfigCopyWith<$Res> {
  factory _$FeeConfigCopyWith(
          _FeeConfig value, $Res Function(_FeeConfig) _then) =
      __$FeeConfigCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'base_fee_rate') String? baseFeeRate,
      @JsonKey(name: 'rate_multi') String? rateMulti,
      @JsonKey(name: 'rate_exp') String? rateExp,
      @JsonKey(name: 'pos_multi') String? posMulti,
      @JsonKey(name: 'pnl_base_rate') String? pnlBaseRate,
      @JsonKey(name: 'max_order_size') String? maxOrderSize,
      @JsonKey(name: 'max_slippage') String? maxSlippage,
      @JsonKey(name: 'buffer_rate') String? bufferRate,
      @JsonKey(name: 'price_factor') String? priceFactor,
      @JsonKey(name: 'hair_cut') String? hairCut});
}

/// @nodoc
class __$FeeConfigCopyWithImpl<$Res> implements _$FeeConfigCopyWith<$Res> {
  __$FeeConfigCopyWithImpl(this._self, this._then);

  final _FeeConfig _self;
  final $Res Function(_FeeConfig) _then;

  /// Create a copy of FeeConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? baseFeeRate = freezed,
    Object? rateMulti = freezed,
    Object? rateExp = freezed,
    Object? posMulti = freezed,
    Object? pnlBaseRate = freezed,
    Object? maxOrderSize = freezed,
    Object? maxSlippage = freezed,
    Object? bufferRate = freezed,
    Object? priceFactor = freezed,
    Object? hairCut = freezed,
  }) {
    return _then(_FeeConfig(
      baseFeeRate: freezed == baseFeeRate
          ? _self.baseFeeRate
          : baseFeeRate // ignore: cast_nullable_to_non_nullable
              as String?,
      rateMulti: freezed == rateMulti
          ? _self.rateMulti
          : rateMulti // ignore: cast_nullable_to_non_nullable
              as String?,
      rateExp: freezed == rateExp
          ? _self.rateExp
          : rateExp // ignore: cast_nullable_to_non_nullable
              as String?,
      posMulti: freezed == posMulti
          ? _self.posMulti
          : posMulti // ignore: cast_nullable_to_non_nullable
              as String?,
      pnlBaseRate: freezed == pnlBaseRate
          ? _self.pnlBaseRate
          : pnlBaseRate // ignore: cast_nullable_to_non_nullable
              as String?,
      maxOrderSize: freezed == maxOrderSize
          ? _self.maxOrderSize
          : maxOrderSize // ignore: cast_nullable_to_non_nullable
              as String?,
      maxSlippage: freezed == maxSlippage
          ? _self.maxSlippage
          : maxSlippage // ignore: cast_nullable_to_non_nullable
              as String?,
      bufferRate: freezed == bufferRate
          ? _self.bufferRate
          : bufferRate // ignore: cast_nullable_to_non_nullable
              as String?,
      priceFactor: freezed == priceFactor
          ? _self.priceFactor
          : priceFactor // ignore: cast_nullable_to_non_nullable
              as String?,
      hairCut: freezed == hairCut
          ? _self.hairCut
          : hairCut // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
