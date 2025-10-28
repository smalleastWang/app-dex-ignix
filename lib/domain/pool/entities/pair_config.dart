import 'package:freezed_annotation/freezed_annotation.dart';

part 'pair_config.freezed.dart';
part 'pair_config.g.dart';

@freezed
abstract class PairConfig with _$PairConfig {
  const factory PairConfig({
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
    @JsonKey(name: 'single_user_hold_limit') String? singleUserHoldLimit,
    @JsonKey(name: 'buffer_rate') String? bufferRate,
    @JsonKey(name: 'fixed_slippage') String? fixedSlippage,
    @JsonKey(name: 'enable_profit_share') bool? enableProfitShare,
  }) = _PairConfig;

  factory PairConfig.fromJson(Map<String, Object?> json) => _$PairConfigFromJson(json);
}

@freezed
abstract class LeverageConfig with _$LeverageConfig {
  const factory LeverageConfig({
    @JsonKey(name: 'min_leverage') int? minLeverage,
    @JsonKey(name: 'max_leverage') int? maxLeverage,
    @JsonKey(name: 'buffer_rate') String? bufferRate,
  }) = _LeverageConfig;

  factory LeverageConfig.fromJson(Map<String, Object?> json) => _$LeverageConfigFromJson(json);
}
