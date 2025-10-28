// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'position_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PositionItem _$PositionItemFromJson(Map<String, dynamic> json) =>
    _PositionItem(
      id: json['id'] as String?,
      poolId: (json['pool_id'] as num?)?.toInt(),
      pairId: json['pair_id'] as String?,
      symbol: json['symbol'] as String?,
      pairLogo: json['pair_logo'] as String?,
      coinCode: json['coin_code'] as String?,
      coinName: json['coin_name'] as String?,
      coinLogo: json['coin_logo'] as String?,
      side: (json['side'] as num?)?.toInt(),
      holdSize: json['hold_size'] as String?,
      holdAv: json['hold_av'] as String?,
      feeMode: (json['fee_mode'] as num?)?.toInt(),
      marginType: (json['margin_type'] as num?)?.toInt(),
      im: json['im'] as String?,
      em: json['em'] as String?,
      leverage: json['leverage'] as String?,
      liqPrice: json['liq_price'] as String?,
      tpPrice: json['tp_price'] as String?,
      slPrice: json['sl_price'] as String?,
      tpSize: json['tp_size'] as String?,
      slSize: json['sl_size'] as String?,
      feeConfig: json['fee_config'] == null
          ? null
          : FeeConfig.fromJson(json['fee_config'] as Map<String, dynamic>),
      unpnl: json['unpnl'] as String?,
      realizePnl: json['realize_pnl'] as String?,
      status: (json['status'] as num?)?.toInt(),
      updatedAt: json['updated_at'] as String?,
      createdAt: json['created_at'] as String?,
      accountId: json['account_id'] as String?,
      positionMode: (json['pos_mode'] as num?)?.toInt(),
      accFundingFee: json['acc_ff'] as String?,
    );

Map<String, dynamic> _$PositionItemToJson(_PositionItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pool_id': instance.poolId,
      'pair_id': instance.pairId,
      'symbol': instance.symbol,
      'pair_logo': instance.pairLogo,
      'coin_code': instance.coinCode,
      'coin_name': instance.coinName,
      'coin_logo': instance.coinLogo,
      'side': instance.side,
      'hold_size': instance.holdSize,
      'hold_av': instance.holdAv,
      'fee_mode': instance.feeMode,
      'margin_type': instance.marginType,
      'im': instance.im,
      'em': instance.em,
      'leverage': instance.leverage,
      'liq_price': instance.liqPrice,
      'tp_price': instance.tpPrice,
      'sl_price': instance.slPrice,
      'tp_size': instance.tpSize,
      'sl_size': instance.slSize,
      'fee_config': instance.feeConfig,
      'unpnl': instance.unpnl,
      'realize_pnl': instance.realizePnl,
      'status': instance.status,
      'updated_at': instance.updatedAt,
      'created_at': instance.createdAt,
      'account_id': instance.accountId,
      'pos_mode': instance.positionMode,
      'acc_ff': instance.accFundingFee,
    };

_FeeConfig _$FeeConfigFromJson(Map<String, dynamic> json) => _FeeConfig(
      baseFeeRate: json['base_fee_rate'] as String?,
      rateMulti: json['rate_multi'] as String?,
      rateExp: json['rate_exp'] as String?,
      posMulti: json['pos_multi'] as String?,
      pnlBaseRate: json['pnl_base_rate'] as String?,
      maxOrderSize: json['max_order_size'] as String?,
      maxSlippage: json['max_slippage'] as String?,
      bufferRate: json['buffer_rate'] as String?,
      priceFactor: json['price_factor'] as String?,
      hairCut: json['hair_cut'] as String?,
    );

Map<String, dynamic> _$FeeConfigToJson(_FeeConfig instance) =>
    <String, dynamic>{
      'base_fee_rate': instance.baseFeeRate,
      'rate_multi': instance.rateMulti,
      'rate_exp': instance.rateExp,
      'pos_multi': instance.posMulti,
      'pnl_base_rate': instance.pnlBaseRate,
      'max_order_size': instance.maxOrderSize,
      'max_slippage': instance.maxSlippage,
      'buffer_rate': instance.bufferRate,
      'price_factor': instance.priceFactor,
      'hair_cut': instance.hairCut,
    };
