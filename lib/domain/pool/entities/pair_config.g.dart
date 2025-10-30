// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pair_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PairConfig _$PairConfigFromJson(Map<String, dynamic> json) => _PairConfig(
      id: (json['id'] as num?)?.toInt(),
      pairId: (json['pair_id'] as num?)?.toInt(),
      pairName: json['pair_name'] as String?,
      priceDecimals: (json['price_decimals'] as num?)?.toInt(),
      accTradedSize: json['acc_traded_size'] as String?,
      holdLongSize: json['hold_long_size'] as String?,
      holdShortSize: json['hold_short_size'] as String?,
      maxLeverage: (json['max_leverage'] as num?)?.toInt(),
      minOrderVol: json['min_order_vol'] as String?,
      maxOrderSize: json['max_order_size'] as String?,
      baseFeeRate: json['base_fee_rate'] as String?,
      rateMultiplier: json['rate_multiplier'] as String?,
      rateExponent: json['rate_exponent'] as String?,
      positionMultiplier: json['position_multiplier'] as String?,
      maxSlippage: json['max_slippage'] as String?,
      pairMaxHoldLimit: json['pair_max_hold_limit'] as String?,
      fundingFee: json['funding_fee'] as String?,
      pnlBaseRate: json['pnl_base_rate'] as String?,
      pnlCut: json['pnl_cut'] as String?,
      status: (json['status'] as num?)?.toInt(),
      remark: json['remark'] as String?,
      updatedAt: json['updated_at'] as String?,
      createdAt: json['created_at'] as String?,
      priceImpactScalar: json['price_impact_scalar'] as String?,
      singleUserHoldLimit: json['single_user_hold_limit'] as String?,
      bufferRate: json['buffer_rate'] as String?,
      fixedSlippage: json['fixed_slippage'] as String?,
      enableProfitShare: json['enable_profit_share'] as bool?,
    );

Map<String, dynamic> _$PairConfigToJson(_PairConfig instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pair_id': instance.pairId,
      'pair_name': instance.pairName,
      'price_decimals': instance.priceDecimals,
      'acc_traded_size': instance.accTradedSize,
      'hold_long_size': instance.holdLongSize,
      'hold_short_size': instance.holdShortSize,
      'max_leverage': instance.maxLeverage,
      'min_order_vol': instance.minOrderVol,
      'max_order_size': instance.maxOrderSize,
      'base_fee_rate': instance.baseFeeRate,
      'rate_multiplier': instance.rateMultiplier,
      'rate_exponent': instance.rateExponent,
      'position_multiplier': instance.positionMultiplier,
      'max_slippage': instance.maxSlippage,
      'pair_max_hold_limit': instance.pairMaxHoldLimit,
      'funding_fee': instance.fundingFee,
      'pnl_base_rate': instance.pnlBaseRate,
      'pnl_cut': instance.pnlCut,
      'status': instance.status,
      'remark': instance.remark,
      'updated_at': instance.updatedAt,
      'created_at': instance.createdAt,
      'price_impact_scalar': instance.priceImpactScalar,
      'single_user_hold_limit': instance.singleUserHoldLimit,
      'buffer_rate': instance.bufferRate,
      'fixed_slippage': instance.fixedSlippage,
      'enable_profit_share': instance.enableProfitShare,
    };

_LeverageConfig _$LeverageConfigFromJson(Map<String, dynamic> json) =>
    _LeverageConfig(
      minLeverage: (json['min_leverage'] as num?)?.toInt(),
      maxLeverage: (json['max_leverage'] as num?)?.toInt(),
      bufferRate: json['buffer_rate'] as String?,
    );

Map<String, dynamic> _$LeverageConfigToJson(_LeverageConfig instance) =>
    <String, dynamic>{
      'min_leverage': instance.minLeverage,
      'max_leverage': instance.maxLeverage,
      'buffer_rate': instance.bufferRate,
    };
