// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pair_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PairConfig {
  @JsonKey(name: 'id')
  int? get id;
  @JsonKey(name: 'pair_id')
  int? get pairId;
  @JsonKey(name: 'pair_name')
  String? get pairName;
  @JsonKey(name: 'price_decimals')
  int? get priceDecimals;
  @JsonKey(name: 'acc_traded_size')
  String? get accTradedSize;
  @JsonKey(name: 'hold_long_size')
  String? get holdLongSize;
  @JsonKey(name: 'hold_short_size')
  String? get holdShortSize;
  @JsonKey(name: 'max_leverage')
  int? get maxLeverage;
  @JsonKey(name: 'min_order_vol')
  String? get minOrderVol;
  @JsonKey(name: 'max_order_size')
  String? get maxOrderSize;
  @JsonKey(name: 'base_fee_rate')
  String? get baseFeeRate;
  @JsonKey(name: 'rate_multiplier')
  String? get rateMultiplier;
  @JsonKey(name: 'rate_exponent')
  String? get rateExponent;
  @JsonKey(name: 'position_multiplier')
  String? get positionMultiplier;
  @JsonKey(name: 'max_slippage')
  String? get maxSlippage;
  @JsonKey(name: 'pair_max_hold_limit')
  String? get pairMaxHoldLimit;
  @JsonKey(name: 'funding_fee')
  String? get fundingFee;
  @JsonKey(name: 'pnl_base_rate')
  String? get pnlBaseRate;
  @JsonKey(name: 'pnl_cut')
  String? get pnlCut;
  @JsonKey(name: 'status')
  int? get status;
  @JsonKey(name: 'remark')
  String? get remark;
  @JsonKey(name: 'updated_at')
  String? get updatedAt;
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @JsonKey(name: 'price_impact_scalar')
  String? get priceImpactScalar;
  @JsonKey(name: 'single_user_hold_limit')
  String? get singleUserHoldLimit;
  @JsonKey(name: 'buffer_rate')
  String? get bufferRate;
  @JsonKey(name: 'fixed_slippage')
  String? get fixedSlippage;
  @JsonKey(name: 'enable_profit_share')
  bool? get enableProfitShare;

  /// Create a copy of PairConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PairConfigCopyWith<PairConfig> get copyWith =>
      _$PairConfigCopyWithImpl<PairConfig>(this as PairConfig, _$identity);

  /// Serializes this PairConfig to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PairConfig &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.pairName, pairName) ||
                other.pairName == pairName) &&
            (identical(other.priceDecimals, priceDecimals) ||
                other.priceDecimals == priceDecimals) &&
            (identical(other.accTradedSize, accTradedSize) ||
                other.accTradedSize == accTradedSize) &&
            (identical(other.holdLongSize, holdLongSize) ||
                other.holdLongSize == holdLongSize) &&
            (identical(other.holdShortSize, holdShortSize) ||
                other.holdShortSize == holdShortSize) &&
            (identical(other.maxLeverage, maxLeverage) ||
                other.maxLeverage == maxLeverage) &&
            (identical(other.minOrderVol, minOrderVol) ||
                other.minOrderVol == minOrderVol) &&
            (identical(other.maxOrderSize, maxOrderSize) ||
                other.maxOrderSize == maxOrderSize) &&
            (identical(other.baseFeeRate, baseFeeRate) ||
                other.baseFeeRate == baseFeeRate) &&
            (identical(other.rateMultiplier, rateMultiplier) ||
                other.rateMultiplier == rateMultiplier) &&
            (identical(other.rateExponent, rateExponent) ||
                other.rateExponent == rateExponent) &&
            (identical(other.positionMultiplier, positionMultiplier) ||
                other.positionMultiplier == positionMultiplier) &&
            (identical(other.maxSlippage, maxSlippage) ||
                other.maxSlippage == maxSlippage) &&
            (identical(other.pairMaxHoldLimit, pairMaxHoldLimit) ||
                other.pairMaxHoldLimit == pairMaxHoldLimit) &&
            (identical(other.fundingFee, fundingFee) ||
                other.fundingFee == fundingFee) &&
            (identical(other.pnlBaseRate, pnlBaseRate) ||
                other.pnlBaseRate == pnlBaseRate) &&
            (identical(other.pnlCut, pnlCut) || other.pnlCut == pnlCut) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.remark, remark) || other.remark == remark) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.priceImpactScalar, priceImpactScalar) ||
                other.priceImpactScalar == priceImpactScalar) &&
            (identical(other.singleUserHoldLimit, singleUserHoldLimit) ||
                other.singleUserHoldLimit == singleUserHoldLimit) &&
            (identical(other.bufferRate, bufferRate) ||
                other.bufferRate == bufferRate) &&
            (identical(other.fixedSlippage, fixedSlippage) ||
                other.fixedSlippage == fixedSlippage) &&
            (identical(other.enableProfitShare, enableProfitShare) ||
                other.enableProfitShare == enableProfitShare));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        pairId,
        pairName,
        priceDecimals,
        accTradedSize,
        holdLongSize,
        holdShortSize,
        maxLeverage,
        minOrderVol,
        maxOrderSize,
        baseFeeRate,
        rateMultiplier,
        rateExponent,
        positionMultiplier,
        maxSlippage,
        pairMaxHoldLimit,
        fundingFee,
        pnlBaseRate,
        pnlCut,
        status,
        remark,
        updatedAt,
        createdAt,
        priceImpactScalar,
        singleUserHoldLimit,
        bufferRate,
        fixedSlippage,
        enableProfitShare
      ]);

  @override
  String toString() {
    return 'PairConfig(id: $id, pairId: $pairId, pairName: $pairName, priceDecimals: $priceDecimals, accTradedSize: $accTradedSize, holdLongSize: $holdLongSize, holdShortSize: $holdShortSize, maxLeverage: $maxLeverage, minOrderVol: $minOrderVol, maxOrderSize: $maxOrderSize, baseFeeRate: $baseFeeRate, rateMultiplier: $rateMultiplier, rateExponent: $rateExponent, positionMultiplier: $positionMultiplier, maxSlippage: $maxSlippage, pairMaxHoldLimit: $pairMaxHoldLimit, fundingFee: $fundingFee, pnlBaseRate: $pnlBaseRate, pnlCut: $pnlCut, status: $status, remark: $remark, updatedAt: $updatedAt, createdAt: $createdAt, priceImpactScalar: $priceImpactScalar, singleUserHoldLimit: $singleUserHoldLimit, bufferRate: $bufferRate, fixedSlippage: $fixedSlippage, enableProfitShare: $enableProfitShare)';
  }
}

/// @nodoc
abstract mixin class $PairConfigCopyWith<$Res> {
  factory $PairConfigCopyWith(
          PairConfig value, $Res Function(PairConfig) _then) =
      _$PairConfigCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'pair_id') int? pairId,
      @JsonKey(name: 'pair_name') String? pairName,
      @JsonKey(name: 'price_decimals') int? priceDecimals,
      @JsonKey(name: 'acc_traded_size') String? accTradedSize,
      @JsonKey(name: 'hold_long_size') String? holdLongSize,
      @JsonKey(name: 'hold_short_size') String? holdShortSize,
      @JsonKey(name: 'max_leverage') int? maxLeverage,
      @JsonKey(name: 'min_order_vol') String? minOrderVol,
      @JsonKey(name: 'max_order_size') String? maxOrderSize,
      @JsonKey(name: 'base_fee_rate') String? baseFeeRate,
      @JsonKey(name: 'rate_multiplier') String? rateMultiplier,
      @JsonKey(name: 'rate_exponent') String? rateExponent,
      @JsonKey(name: 'position_multiplier') String? positionMultiplier,
      @JsonKey(name: 'max_slippage') String? maxSlippage,
      @JsonKey(name: 'pair_max_hold_limit') String? pairMaxHoldLimit,
      @JsonKey(name: 'funding_fee') String? fundingFee,
      @JsonKey(name: 'pnl_base_rate') String? pnlBaseRate,
      @JsonKey(name: 'pnl_cut') String? pnlCut,
      @JsonKey(name: 'status') int? status,
      @JsonKey(name: 'remark') String? remark,
      @JsonKey(name: 'updated_at') String? updatedAt,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'price_impact_scalar') String? priceImpactScalar,
      @JsonKey(name: 'single_user_hold_limit') String? singleUserHoldLimit,
      @JsonKey(name: 'buffer_rate') String? bufferRate,
      @JsonKey(name: 'fixed_slippage') String? fixedSlippage,
      @JsonKey(name: 'enable_profit_share') bool? enableProfitShare});
}

/// @nodoc
class _$PairConfigCopyWithImpl<$Res> implements $PairConfigCopyWith<$Res> {
  _$PairConfigCopyWithImpl(this._self, this._then);

  final PairConfig _self;
  final $Res Function(PairConfig) _then;

  /// Create a copy of PairConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? pairId = freezed,
    Object? pairName = freezed,
    Object? priceDecimals = freezed,
    Object? accTradedSize = freezed,
    Object? holdLongSize = freezed,
    Object? holdShortSize = freezed,
    Object? maxLeverage = freezed,
    Object? minOrderVol = freezed,
    Object? maxOrderSize = freezed,
    Object? baseFeeRate = freezed,
    Object? rateMultiplier = freezed,
    Object? rateExponent = freezed,
    Object? positionMultiplier = freezed,
    Object? maxSlippage = freezed,
    Object? pairMaxHoldLimit = freezed,
    Object? fundingFee = freezed,
    Object? pnlBaseRate = freezed,
    Object? pnlCut = freezed,
    Object? status = freezed,
    Object? remark = freezed,
    Object? updatedAt = freezed,
    Object? createdAt = freezed,
    Object? priceImpactScalar = freezed,
    Object? singleUserHoldLimit = freezed,
    Object? bufferRate = freezed,
    Object? fixedSlippage = freezed,
    Object? enableProfitShare = freezed,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as int?,
      pairName: freezed == pairName
          ? _self.pairName
          : pairName // ignore: cast_nullable_to_non_nullable
              as String?,
      priceDecimals: freezed == priceDecimals
          ? _self.priceDecimals
          : priceDecimals // ignore: cast_nullable_to_non_nullable
              as int?,
      accTradedSize: freezed == accTradedSize
          ? _self.accTradedSize
          : accTradedSize // ignore: cast_nullable_to_non_nullable
              as String?,
      holdLongSize: freezed == holdLongSize
          ? _self.holdLongSize
          : holdLongSize // ignore: cast_nullable_to_non_nullable
              as String?,
      holdShortSize: freezed == holdShortSize
          ? _self.holdShortSize
          : holdShortSize // ignore: cast_nullable_to_non_nullable
              as String?,
      maxLeverage: freezed == maxLeverage
          ? _self.maxLeverage
          : maxLeverage // ignore: cast_nullable_to_non_nullable
              as int?,
      minOrderVol: freezed == minOrderVol
          ? _self.minOrderVol
          : minOrderVol // ignore: cast_nullable_to_non_nullable
              as String?,
      maxOrderSize: freezed == maxOrderSize
          ? _self.maxOrderSize
          : maxOrderSize // ignore: cast_nullable_to_non_nullable
              as String?,
      baseFeeRate: freezed == baseFeeRate
          ? _self.baseFeeRate
          : baseFeeRate // ignore: cast_nullable_to_non_nullable
              as String?,
      rateMultiplier: freezed == rateMultiplier
          ? _self.rateMultiplier
          : rateMultiplier // ignore: cast_nullable_to_non_nullable
              as String?,
      rateExponent: freezed == rateExponent
          ? _self.rateExponent
          : rateExponent // ignore: cast_nullable_to_non_nullable
              as String?,
      positionMultiplier: freezed == positionMultiplier
          ? _self.positionMultiplier
          : positionMultiplier // ignore: cast_nullable_to_non_nullable
              as String?,
      maxSlippage: freezed == maxSlippage
          ? _self.maxSlippage
          : maxSlippage // ignore: cast_nullable_to_non_nullable
              as String?,
      pairMaxHoldLimit: freezed == pairMaxHoldLimit
          ? _self.pairMaxHoldLimit
          : pairMaxHoldLimit // ignore: cast_nullable_to_non_nullable
              as String?,
      fundingFee: freezed == fundingFee
          ? _self.fundingFee
          : fundingFee // ignore: cast_nullable_to_non_nullable
              as String?,
      pnlBaseRate: freezed == pnlBaseRate
          ? _self.pnlBaseRate
          : pnlBaseRate // ignore: cast_nullable_to_non_nullable
              as String?,
      pnlCut: freezed == pnlCut
          ? _self.pnlCut
          : pnlCut // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      remark: freezed == remark
          ? _self.remark
          : remark // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      priceImpactScalar: freezed == priceImpactScalar
          ? _self.priceImpactScalar
          : priceImpactScalar // ignore: cast_nullable_to_non_nullable
              as String?,
      singleUserHoldLimit: freezed == singleUserHoldLimit
          ? _self.singleUserHoldLimit
          : singleUserHoldLimit // ignore: cast_nullable_to_non_nullable
              as String?,
      bufferRate: freezed == bufferRate
          ? _self.bufferRate
          : bufferRate // ignore: cast_nullable_to_non_nullable
              as String?,
      fixedSlippage: freezed == fixedSlippage
          ? _self.fixedSlippage
          : fixedSlippage // ignore: cast_nullable_to_non_nullable
              as String?,
      enableProfitShare: freezed == enableProfitShare
          ? _self.enableProfitShare
          : enableProfitShare // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PairConfig].
extension PairConfigPatterns on PairConfig {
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
    TResult Function(_PairConfig value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PairConfig() when $default != null:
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
    TResult Function(_PairConfig value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairConfig():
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
    TResult? Function(_PairConfig value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairConfig() when $default != null:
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
            @JsonKey(name: 'pair_id') int? pairId,
            @JsonKey(name: 'pair_name') String? pairName,
            @JsonKey(name: 'price_decimals') int? priceDecimals,
            @JsonKey(name: 'acc_traded_size') String? accTradedSize,
            @JsonKey(name: 'hold_long_size') String? holdLongSize,
            @JsonKey(name: 'hold_short_size') String? holdShortSize,
            @JsonKey(name: 'max_leverage') int? maxLeverage,
            @JsonKey(name: 'min_order_vol') String? minOrderVol,
            @JsonKey(name: 'max_order_size') String? maxOrderSize,
            @JsonKey(name: 'base_fee_rate') String? baseFeeRate,
            @JsonKey(name: 'rate_multiplier') String? rateMultiplier,
            @JsonKey(name: 'rate_exponent') String? rateExponent,
            @JsonKey(name: 'position_multiplier') String? positionMultiplier,
            @JsonKey(name: 'max_slippage') String? maxSlippage,
            @JsonKey(name: 'pair_max_hold_limit') String? pairMaxHoldLimit,
            @JsonKey(name: 'funding_fee') String? fundingFee,
            @JsonKey(name: 'pnl_base_rate') String? pnlBaseRate,
            @JsonKey(name: 'pnl_cut') String? pnlCut,
            @JsonKey(name: 'status') int? status,
            @JsonKey(name: 'remark') String? remark,
            @JsonKey(name: 'updated_at') String? updatedAt,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'price_impact_scalar') String? priceImpactScalar,
            @JsonKey(name: 'single_user_hold_limit')
            String? singleUserHoldLimit,
            @JsonKey(name: 'buffer_rate') String? bufferRate,
            @JsonKey(name: 'fixed_slippage') String? fixedSlippage,
            @JsonKey(name: 'enable_profit_share') bool? enableProfitShare)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PairConfig() when $default != null:
        return $default(
            _that.id,
            _that.pairId,
            _that.pairName,
            _that.priceDecimals,
            _that.accTradedSize,
            _that.holdLongSize,
            _that.holdShortSize,
            _that.maxLeverage,
            _that.minOrderVol,
            _that.maxOrderSize,
            _that.baseFeeRate,
            _that.rateMultiplier,
            _that.rateExponent,
            _that.positionMultiplier,
            _that.maxSlippage,
            _that.pairMaxHoldLimit,
            _that.fundingFee,
            _that.pnlBaseRate,
            _that.pnlCut,
            _that.status,
            _that.remark,
            _that.updatedAt,
            _that.createdAt,
            _that.priceImpactScalar,
            _that.singleUserHoldLimit,
            _that.bufferRate,
            _that.fixedSlippage,
            _that.enableProfitShare);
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
            @JsonKey(name: 'pair_id') int? pairId,
            @JsonKey(name: 'pair_name') String? pairName,
            @JsonKey(name: 'price_decimals') int? priceDecimals,
            @JsonKey(name: 'acc_traded_size') String? accTradedSize,
            @JsonKey(name: 'hold_long_size') String? holdLongSize,
            @JsonKey(name: 'hold_short_size') String? holdShortSize,
            @JsonKey(name: 'max_leverage') int? maxLeverage,
            @JsonKey(name: 'min_order_vol') String? minOrderVol,
            @JsonKey(name: 'max_order_size') String? maxOrderSize,
            @JsonKey(name: 'base_fee_rate') String? baseFeeRate,
            @JsonKey(name: 'rate_multiplier') String? rateMultiplier,
            @JsonKey(name: 'rate_exponent') String? rateExponent,
            @JsonKey(name: 'position_multiplier') String? positionMultiplier,
            @JsonKey(name: 'max_slippage') String? maxSlippage,
            @JsonKey(name: 'pair_max_hold_limit') String? pairMaxHoldLimit,
            @JsonKey(name: 'funding_fee') String? fundingFee,
            @JsonKey(name: 'pnl_base_rate') String? pnlBaseRate,
            @JsonKey(name: 'pnl_cut') String? pnlCut,
            @JsonKey(name: 'status') int? status,
            @JsonKey(name: 'remark') String? remark,
            @JsonKey(name: 'updated_at') String? updatedAt,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'price_impact_scalar') String? priceImpactScalar,
            @JsonKey(name: 'single_user_hold_limit')
            String? singleUserHoldLimit,
            @JsonKey(name: 'buffer_rate') String? bufferRate,
            @JsonKey(name: 'fixed_slippage') String? fixedSlippage,
            @JsonKey(name: 'enable_profit_share') bool? enableProfitShare)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairConfig():
        return $default(
            _that.id,
            _that.pairId,
            _that.pairName,
            _that.priceDecimals,
            _that.accTradedSize,
            _that.holdLongSize,
            _that.holdShortSize,
            _that.maxLeverage,
            _that.minOrderVol,
            _that.maxOrderSize,
            _that.baseFeeRate,
            _that.rateMultiplier,
            _that.rateExponent,
            _that.positionMultiplier,
            _that.maxSlippage,
            _that.pairMaxHoldLimit,
            _that.fundingFee,
            _that.pnlBaseRate,
            _that.pnlCut,
            _that.status,
            _that.remark,
            _that.updatedAt,
            _that.createdAt,
            _that.priceImpactScalar,
            _that.singleUserHoldLimit,
            _that.bufferRate,
            _that.fixedSlippage,
            _that.enableProfitShare);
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
            @JsonKey(name: 'pair_id') int? pairId,
            @JsonKey(name: 'pair_name') String? pairName,
            @JsonKey(name: 'price_decimals') int? priceDecimals,
            @JsonKey(name: 'acc_traded_size') String? accTradedSize,
            @JsonKey(name: 'hold_long_size') String? holdLongSize,
            @JsonKey(name: 'hold_short_size') String? holdShortSize,
            @JsonKey(name: 'max_leverage') int? maxLeverage,
            @JsonKey(name: 'min_order_vol') String? minOrderVol,
            @JsonKey(name: 'max_order_size') String? maxOrderSize,
            @JsonKey(name: 'base_fee_rate') String? baseFeeRate,
            @JsonKey(name: 'rate_multiplier') String? rateMultiplier,
            @JsonKey(name: 'rate_exponent') String? rateExponent,
            @JsonKey(name: 'position_multiplier') String? positionMultiplier,
            @JsonKey(name: 'max_slippage') String? maxSlippage,
            @JsonKey(name: 'pair_max_hold_limit') String? pairMaxHoldLimit,
            @JsonKey(name: 'funding_fee') String? fundingFee,
            @JsonKey(name: 'pnl_base_rate') String? pnlBaseRate,
            @JsonKey(name: 'pnl_cut') String? pnlCut,
            @JsonKey(name: 'status') int? status,
            @JsonKey(name: 'remark') String? remark,
            @JsonKey(name: 'updated_at') String? updatedAt,
            @JsonKey(name: 'created_at') String? createdAt,
            @JsonKey(name: 'price_impact_scalar') String? priceImpactScalar,
            @JsonKey(name: 'single_user_hold_limit')
            String? singleUserHoldLimit,
            @JsonKey(name: 'buffer_rate') String? bufferRate,
            @JsonKey(name: 'fixed_slippage') String? fixedSlippage,
            @JsonKey(name: 'enable_profit_share') bool? enableProfitShare)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PairConfig() when $default != null:
        return $default(
            _that.id,
            _that.pairId,
            _that.pairName,
            _that.priceDecimals,
            _that.accTradedSize,
            _that.holdLongSize,
            _that.holdShortSize,
            _that.maxLeverage,
            _that.minOrderVol,
            _that.maxOrderSize,
            _that.baseFeeRate,
            _that.rateMultiplier,
            _that.rateExponent,
            _that.positionMultiplier,
            _that.maxSlippage,
            _that.pairMaxHoldLimit,
            _that.fundingFee,
            _that.pnlBaseRate,
            _that.pnlCut,
            _that.status,
            _that.remark,
            _that.updatedAt,
            _that.createdAt,
            _that.priceImpactScalar,
            _that.singleUserHoldLimit,
            _that.bufferRate,
            _that.fixedSlippage,
            _that.enableProfitShare);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PairConfig implements PairConfig {
  const _PairConfig(
      {@JsonKey(name: 'id') this.id,
      @JsonKey(name: 'pair_id') this.pairId,
      @JsonKey(name: 'pair_name') this.pairName,
      @JsonKey(name: 'price_decimals') this.priceDecimals,
      @JsonKey(name: 'acc_traded_size') this.accTradedSize,
      @JsonKey(name: 'hold_long_size') this.holdLongSize,
      @JsonKey(name: 'hold_short_size') this.holdShortSize,
      @JsonKey(name: 'max_leverage') this.maxLeverage,
      @JsonKey(name: 'min_order_vol') this.minOrderVol,
      @JsonKey(name: 'max_order_size') this.maxOrderSize,
      @JsonKey(name: 'base_fee_rate') this.baseFeeRate,
      @JsonKey(name: 'rate_multiplier') this.rateMultiplier,
      @JsonKey(name: 'rate_exponent') this.rateExponent,
      @JsonKey(name: 'position_multiplier') this.positionMultiplier,
      @JsonKey(name: 'max_slippage') this.maxSlippage,
      @JsonKey(name: 'pair_max_hold_limit') this.pairMaxHoldLimit,
      @JsonKey(name: 'funding_fee') this.fundingFee,
      @JsonKey(name: 'pnl_base_rate') this.pnlBaseRate,
      @JsonKey(name: 'pnl_cut') this.pnlCut,
      @JsonKey(name: 'status') this.status,
      @JsonKey(name: 'remark') this.remark,
      @JsonKey(name: 'updated_at') this.updatedAt,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'price_impact_scalar') this.priceImpactScalar,
      @JsonKey(name: 'single_user_hold_limit') this.singleUserHoldLimit,
      @JsonKey(name: 'buffer_rate') this.bufferRate,
      @JsonKey(name: 'fixed_slippage') this.fixedSlippage,
      @JsonKey(name: 'enable_profit_share') this.enableProfitShare});
  factory _PairConfig.fromJson(Map<String, dynamic> json) =>
      _$PairConfigFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int? id;
  @override
  @JsonKey(name: 'pair_id')
  final int? pairId;
  @override
  @JsonKey(name: 'pair_name')
  final String? pairName;
  @override
  @JsonKey(name: 'price_decimals')
  final int? priceDecimals;
  @override
  @JsonKey(name: 'acc_traded_size')
  final String? accTradedSize;
  @override
  @JsonKey(name: 'hold_long_size')
  final String? holdLongSize;
  @override
  @JsonKey(name: 'hold_short_size')
  final String? holdShortSize;
  @override
  @JsonKey(name: 'max_leverage')
  final int? maxLeverage;
  @override
  @JsonKey(name: 'min_order_vol')
  final String? minOrderVol;
  @override
  @JsonKey(name: 'max_order_size')
  final String? maxOrderSize;
  @override
  @JsonKey(name: 'base_fee_rate')
  final String? baseFeeRate;
  @override
  @JsonKey(name: 'rate_multiplier')
  final String? rateMultiplier;
  @override
  @JsonKey(name: 'rate_exponent')
  final String? rateExponent;
  @override
  @JsonKey(name: 'position_multiplier')
  final String? positionMultiplier;
  @override
  @JsonKey(name: 'max_slippage')
  final String? maxSlippage;
  @override
  @JsonKey(name: 'pair_max_hold_limit')
  final String? pairMaxHoldLimit;
  @override
  @JsonKey(name: 'funding_fee')
  final String? fundingFee;
  @override
  @JsonKey(name: 'pnl_base_rate')
  final String? pnlBaseRate;
  @override
  @JsonKey(name: 'pnl_cut')
  final String? pnlCut;
  @override
  @JsonKey(name: 'status')
  final int? status;
  @override
  @JsonKey(name: 'remark')
  final String? remark;
  @override
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'price_impact_scalar')
  final String? priceImpactScalar;
  @override
  @JsonKey(name: 'single_user_hold_limit')
  final String? singleUserHoldLimit;
  @override
  @JsonKey(name: 'buffer_rate')
  final String? bufferRate;
  @override
  @JsonKey(name: 'fixed_slippage')
  final String? fixedSlippage;
  @override
  @JsonKey(name: 'enable_profit_share')
  final bool? enableProfitShare;

  /// Create a copy of PairConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PairConfigCopyWith<_PairConfig> get copyWith =>
      __$PairConfigCopyWithImpl<_PairConfig>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PairConfigToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PairConfig &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.pairId, pairId) || other.pairId == pairId) &&
            (identical(other.pairName, pairName) ||
                other.pairName == pairName) &&
            (identical(other.priceDecimals, priceDecimals) ||
                other.priceDecimals == priceDecimals) &&
            (identical(other.accTradedSize, accTradedSize) ||
                other.accTradedSize == accTradedSize) &&
            (identical(other.holdLongSize, holdLongSize) ||
                other.holdLongSize == holdLongSize) &&
            (identical(other.holdShortSize, holdShortSize) ||
                other.holdShortSize == holdShortSize) &&
            (identical(other.maxLeverage, maxLeverage) ||
                other.maxLeverage == maxLeverage) &&
            (identical(other.minOrderVol, minOrderVol) ||
                other.minOrderVol == minOrderVol) &&
            (identical(other.maxOrderSize, maxOrderSize) ||
                other.maxOrderSize == maxOrderSize) &&
            (identical(other.baseFeeRate, baseFeeRate) ||
                other.baseFeeRate == baseFeeRate) &&
            (identical(other.rateMultiplier, rateMultiplier) ||
                other.rateMultiplier == rateMultiplier) &&
            (identical(other.rateExponent, rateExponent) ||
                other.rateExponent == rateExponent) &&
            (identical(other.positionMultiplier, positionMultiplier) ||
                other.positionMultiplier == positionMultiplier) &&
            (identical(other.maxSlippage, maxSlippage) ||
                other.maxSlippage == maxSlippage) &&
            (identical(other.pairMaxHoldLimit, pairMaxHoldLimit) ||
                other.pairMaxHoldLimit == pairMaxHoldLimit) &&
            (identical(other.fundingFee, fundingFee) ||
                other.fundingFee == fundingFee) &&
            (identical(other.pnlBaseRate, pnlBaseRate) ||
                other.pnlBaseRate == pnlBaseRate) &&
            (identical(other.pnlCut, pnlCut) || other.pnlCut == pnlCut) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.remark, remark) || other.remark == remark) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.priceImpactScalar, priceImpactScalar) ||
                other.priceImpactScalar == priceImpactScalar) &&
            (identical(other.singleUserHoldLimit, singleUserHoldLimit) ||
                other.singleUserHoldLimit == singleUserHoldLimit) &&
            (identical(other.bufferRate, bufferRate) ||
                other.bufferRate == bufferRate) &&
            (identical(other.fixedSlippage, fixedSlippage) ||
                other.fixedSlippage == fixedSlippage) &&
            (identical(other.enableProfitShare, enableProfitShare) ||
                other.enableProfitShare == enableProfitShare));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        pairId,
        pairName,
        priceDecimals,
        accTradedSize,
        holdLongSize,
        holdShortSize,
        maxLeverage,
        minOrderVol,
        maxOrderSize,
        baseFeeRate,
        rateMultiplier,
        rateExponent,
        positionMultiplier,
        maxSlippage,
        pairMaxHoldLimit,
        fundingFee,
        pnlBaseRate,
        pnlCut,
        status,
        remark,
        updatedAt,
        createdAt,
        priceImpactScalar,
        singleUserHoldLimit,
        bufferRate,
        fixedSlippage,
        enableProfitShare
      ]);

  @override
  String toString() {
    return 'PairConfig(id: $id, pairId: $pairId, pairName: $pairName, priceDecimals: $priceDecimals, accTradedSize: $accTradedSize, holdLongSize: $holdLongSize, holdShortSize: $holdShortSize, maxLeverage: $maxLeverage, minOrderVol: $minOrderVol, maxOrderSize: $maxOrderSize, baseFeeRate: $baseFeeRate, rateMultiplier: $rateMultiplier, rateExponent: $rateExponent, positionMultiplier: $positionMultiplier, maxSlippage: $maxSlippage, pairMaxHoldLimit: $pairMaxHoldLimit, fundingFee: $fundingFee, pnlBaseRate: $pnlBaseRate, pnlCut: $pnlCut, status: $status, remark: $remark, updatedAt: $updatedAt, createdAt: $createdAt, priceImpactScalar: $priceImpactScalar, singleUserHoldLimit: $singleUserHoldLimit, bufferRate: $bufferRate, fixedSlippage: $fixedSlippage, enableProfitShare: $enableProfitShare)';
  }
}

/// @nodoc
abstract mixin class _$PairConfigCopyWith<$Res>
    implements $PairConfigCopyWith<$Res> {
  factory _$PairConfigCopyWith(
          _PairConfig value, $Res Function(_PairConfig) _then) =
      __$PairConfigCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') int? id,
      @JsonKey(name: 'pair_id') int? pairId,
      @JsonKey(name: 'pair_name') String? pairName,
      @JsonKey(name: 'price_decimals') int? priceDecimals,
      @JsonKey(name: 'acc_traded_size') String? accTradedSize,
      @JsonKey(name: 'hold_long_size') String? holdLongSize,
      @JsonKey(name: 'hold_short_size') String? holdShortSize,
      @JsonKey(name: 'max_leverage') int? maxLeverage,
      @JsonKey(name: 'min_order_vol') String? minOrderVol,
      @JsonKey(name: 'max_order_size') String? maxOrderSize,
      @JsonKey(name: 'base_fee_rate') String? baseFeeRate,
      @JsonKey(name: 'rate_multiplier') String? rateMultiplier,
      @JsonKey(name: 'rate_exponent') String? rateExponent,
      @JsonKey(name: 'position_multiplier') String? positionMultiplier,
      @JsonKey(name: 'max_slippage') String? maxSlippage,
      @JsonKey(name: 'pair_max_hold_limit') String? pairMaxHoldLimit,
      @JsonKey(name: 'funding_fee') String? fundingFee,
      @JsonKey(name: 'pnl_base_rate') String? pnlBaseRate,
      @JsonKey(name: 'pnl_cut') String? pnlCut,
      @JsonKey(name: 'status') int? status,
      @JsonKey(name: 'remark') String? remark,
      @JsonKey(name: 'updated_at') String? updatedAt,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'price_impact_scalar') String? priceImpactScalar,
      @JsonKey(name: 'single_user_hold_limit') String? singleUserHoldLimit,
      @JsonKey(name: 'buffer_rate') String? bufferRate,
      @JsonKey(name: 'fixed_slippage') String? fixedSlippage,
      @JsonKey(name: 'enable_profit_share') bool? enableProfitShare});
}

/// @nodoc
class __$PairConfigCopyWithImpl<$Res> implements _$PairConfigCopyWith<$Res> {
  __$PairConfigCopyWithImpl(this._self, this._then);

  final _PairConfig _self;
  final $Res Function(_PairConfig) _then;

  /// Create a copy of PairConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? pairId = freezed,
    Object? pairName = freezed,
    Object? priceDecimals = freezed,
    Object? accTradedSize = freezed,
    Object? holdLongSize = freezed,
    Object? holdShortSize = freezed,
    Object? maxLeverage = freezed,
    Object? minOrderVol = freezed,
    Object? maxOrderSize = freezed,
    Object? baseFeeRate = freezed,
    Object? rateMultiplier = freezed,
    Object? rateExponent = freezed,
    Object? positionMultiplier = freezed,
    Object? maxSlippage = freezed,
    Object? pairMaxHoldLimit = freezed,
    Object? fundingFee = freezed,
    Object? pnlBaseRate = freezed,
    Object? pnlCut = freezed,
    Object? status = freezed,
    Object? remark = freezed,
    Object? updatedAt = freezed,
    Object? createdAt = freezed,
    Object? priceImpactScalar = freezed,
    Object? singleUserHoldLimit = freezed,
    Object? bufferRate = freezed,
    Object? fixedSlippage = freezed,
    Object? enableProfitShare = freezed,
  }) {
    return _then(_PairConfig(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      pairId: freezed == pairId
          ? _self.pairId
          : pairId // ignore: cast_nullable_to_non_nullable
              as int?,
      pairName: freezed == pairName
          ? _self.pairName
          : pairName // ignore: cast_nullable_to_non_nullable
              as String?,
      priceDecimals: freezed == priceDecimals
          ? _self.priceDecimals
          : priceDecimals // ignore: cast_nullable_to_non_nullable
              as int?,
      accTradedSize: freezed == accTradedSize
          ? _self.accTradedSize
          : accTradedSize // ignore: cast_nullable_to_non_nullable
              as String?,
      holdLongSize: freezed == holdLongSize
          ? _self.holdLongSize
          : holdLongSize // ignore: cast_nullable_to_non_nullable
              as String?,
      holdShortSize: freezed == holdShortSize
          ? _self.holdShortSize
          : holdShortSize // ignore: cast_nullable_to_non_nullable
              as String?,
      maxLeverage: freezed == maxLeverage
          ? _self.maxLeverage
          : maxLeverage // ignore: cast_nullable_to_non_nullable
              as int?,
      minOrderVol: freezed == minOrderVol
          ? _self.minOrderVol
          : minOrderVol // ignore: cast_nullable_to_non_nullable
              as String?,
      maxOrderSize: freezed == maxOrderSize
          ? _self.maxOrderSize
          : maxOrderSize // ignore: cast_nullable_to_non_nullable
              as String?,
      baseFeeRate: freezed == baseFeeRate
          ? _self.baseFeeRate
          : baseFeeRate // ignore: cast_nullable_to_non_nullable
              as String?,
      rateMultiplier: freezed == rateMultiplier
          ? _self.rateMultiplier
          : rateMultiplier // ignore: cast_nullable_to_non_nullable
              as String?,
      rateExponent: freezed == rateExponent
          ? _self.rateExponent
          : rateExponent // ignore: cast_nullable_to_non_nullable
              as String?,
      positionMultiplier: freezed == positionMultiplier
          ? _self.positionMultiplier
          : positionMultiplier // ignore: cast_nullable_to_non_nullable
              as String?,
      maxSlippage: freezed == maxSlippage
          ? _self.maxSlippage
          : maxSlippage // ignore: cast_nullable_to_non_nullable
              as String?,
      pairMaxHoldLimit: freezed == pairMaxHoldLimit
          ? _self.pairMaxHoldLimit
          : pairMaxHoldLimit // ignore: cast_nullable_to_non_nullable
              as String?,
      fundingFee: freezed == fundingFee
          ? _self.fundingFee
          : fundingFee // ignore: cast_nullable_to_non_nullable
              as String?,
      pnlBaseRate: freezed == pnlBaseRate
          ? _self.pnlBaseRate
          : pnlBaseRate // ignore: cast_nullable_to_non_nullable
              as String?,
      pnlCut: freezed == pnlCut
          ? _self.pnlCut
          : pnlCut // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      remark: freezed == remark
          ? _self.remark
          : remark // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      priceImpactScalar: freezed == priceImpactScalar
          ? _self.priceImpactScalar
          : priceImpactScalar // ignore: cast_nullable_to_non_nullable
              as String?,
      singleUserHoldLimit: freezed == singleUserHoldLimit
          ? _self.singleUserHoldLimit
          : singleUserHoldLimit // ignore: cast_nullable_to_non_nullable
              as String?,
      bufferRate: freezed == bufferRate
          ? _self.bufferRate
          : bufferRate // ignore: cast_nullable_to_non_nullable
              as String?,
      fixedSlippage: freezed == fixedSlippage
          ? _self.fixedSlippage
          : fixedSlippage // ignore: cast_nullable_to_non_nullable
              as String?,
      enableProfitShare: freezed == enableProfitShare
          ? _self.enableProfitShare
          : enableProfitShare // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
mixin _$LeverageConfig {
  @JsonKey(name: 'min_leverage')
  int? get minLeverage;
  @JsonKey(name: 'max_leverage')
  int? get maxLeverage;
  @JsonKey(name: 'buffer_rate')
  String? get bufferRate;

  /// Create a copy of LeverageConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LeverageConfigCopyWith<LeverageConfig> get copyWith =>
      _$LeverageConfigCopyWithImpl<LeverageConfig>(
          this as LeverageConfig, _$identity);

  /// Serializes this LeverageConfig to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LeverageConfig &&
            (identical(other.minLeverage, minLeverage) ||
                other.minLeverage == minLeverage) &&
            (identical(other.maxLeverage, maxLeverage) ||
                other.maxLeverage == maxLeverage) &&
            (identical(other.bufferRate, bufferRate) ||
                other.bufferRate == bufferRate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, minLeverage, maxLeverage, bufferRate);

  @override
  String toString() {
    return 'LeverageConfig(minLeverage: $minLeverage, maxLeverage: $maxLeverage, bufferRate: $bufferRate)';
  }
}

/// @nodoc
abstract mixin class $LeverageConfigCopyWith<$Res> {
  factory $LeverageConfigCopyWith(
          LeverageConfig value, $Res Function(LeverageConfig) _then) =
      _$LeverageConfigCopyWithImpl;
  @useResult
  $Res call(
      {@JsonKey(name: 'min_leverage') int? minLeverage,
      @JsonKey(name: 'max_leverage') int? maxLeverage,
      @JsonKey(name: 'buffer_rate') String? bufferRate});
}

/// @nodoc
class _$LeverageConfigCopyWithImpl<$Res>
    implements $LeverageConfigCopyWith<$Res> {
  _$LeverageConfigCopyWithImpl(this._self, this._then);

  final LeverageConfig _self;
  final $Res Function(LeverageConfig) _then;

  /// Create a copy of LeverageConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? minLeverage = freezed,
    Object? maxLeverage = freezed,
    Object? bufferRate = freezed,
  }) {
    return _then(_self.copyWith(
      minLeverage: freezed == minLeverage
          ? _self.minLeverage
          : minLeverage // ignore: cast_nullable_to_non_nullable
              as int?,
      maxLeverage: freezed == maxLeverage
          ? _self.maxLeverage
          : maxLeverage // ignore: cast_nullable_to_non_nullable
              as int?,
      bufferRate: freezed == bufferRate
          ? _self.bufferRate
          : bufferRate // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [LeverageConfig].
extension LeverageConfigPatterns on LeverageConfig {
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
    TResult Function(_LeverageConfig value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LeverageConfig() when $default != null:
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
    TResult Function(_LeverageConfig value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LeverageConfig():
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
    TResult? Function(_LeverageConfig value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LeverageConfig() when $default != null:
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
            @JsonKey(name: 'min_leverage') int? minLeverage,
            @JsonKey(name: 'max_leverage') int? maxLeverage,
            @JsonKey(name: 'buffer_rate') String? bufferRate)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LeverageConfig() when $default != null:
        return $default(_that.minLeverage, _that.maxLeverage, _that.bufferRate);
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
            @JsonKey(name: 'min_leverage') int? minLeverage,
            @JsonKey(name: 'max_leverage') int? maxLeverage,
            @JsonKey(name: 'buffer_rate') String? bufferRate)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LeverageConfig():
        return $default(_that.minLeverage, _that.maxLeverage, _that.bufferRate);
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
            @JsonKey(name: 'min_leverage') int? minLeverage,
            @JsonKey(name: 'max_leverage') int? maxLeverage,
            @JsonKey(name: 'buffer_rate') String? bufferRate)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LeverageConfig() when $default != null:
        return $default(_that.minLeverage, _that.maxLeverage, _that.bufferRate);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _LeverageConfig implements LeverageConfig {
  const _LeverageConfig(
      {@JsonKey(name: 'min_leverage') this.minLeverage,
      @JsonKey(name: 'max_leverage') this.maxLeverage,
      @JsonKey(name: 'buffer_rate') this.bufferRate});
  factory _LeverageConfig.fromJson(Map<String, dynamic> json) =>
      _$LeverageConfigFromJson(json);

  @override
  @JsonKey(name: 'min_leverage')
  final int? minLeverage;
  @override
  @JsonKey(name: 'max_leverage')
  final int? maxLeverage;
  @override
  @JsonKey(name: 'buffer_rate')
  final String? bufferRate;

  /// Create a copy of LeverageConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LeverageConfigCopyWith<_LeverageConfig> get copyWith =>
      __$LeverageConfigCopyWithImpl<_LeverageConfig>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LeverageConfigToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LeverageConfig &&
            (identical(other.minLeverage, minLeverage) ||
                other.minLeverage == minLeverage) &&
            (identical(other.maxLeverage, maxLeverage) ||
                other.maxLeverage == maxLeverage) &&
            (identical(other.bufferRate, bufferRate) ||
                other.bufferRate == bufferRate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, minLeverage, maxLeverage, bufferRate);

  @override
  String toString() {
    return 'LeverageConfig(minLeverage: $minLeverage, maxLeverage: $maxLeverage, bufferRate: $bufferRate)';
  }
}

/// @nodoc
abstract mixin class _$LeverageConfigCopyWith<$Res>
    implements $LeverageConfigCopyWith<$Res> {
  factory _$LeverageConfigCopyWith(
          _LeverageConfig value, $Res Function(_LeverageConfig) _then) =
      __$LeverageConfigCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'min_leverage') int? minLeverage,
      @JsonKey(name: 'max_leverage') int? maxLeverage,
      @JsonKey(name: 'buffer_rate') String? bufferRate});
}

/// @nodoc
class __$LeverageConfigCopyWithImpl<$Res>
    implements _$LeverageConfigCopyWith<$Res> {
  __$LeverageConfigCopyWithImpl(this._self, this._then);

  final _LeverageConfig _self;
  final $Res Function(_LeverageConfig) _then;

  /// Create a copy of LeverageConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? minLeverage = freezed,
    Object? maxLeverage = freezed,
    Object? bufferRate = freezed,
  }) {
    return _then(_LeverageConfig(
      minLeverage: freezed == minLeverage
          ? _self.minLeverage
          : minLeverage // ignore: cast_nullable_to_non_nullable
              as int?,
      maxLeverage: freezed == maxLeverage
          ? _self.maxLeverage
          : maxLeverage // ignore: cast_nullable_to_non_nullable
              as int?,
      bufferRate: freezed == bufferRate
          ? _self.bufferRate
          : bufferRate // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
