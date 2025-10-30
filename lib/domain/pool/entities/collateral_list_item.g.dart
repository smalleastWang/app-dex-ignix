// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collateral_list_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CollateralListItem _$CollateralListItemFromJson(Map<String, dynamic> json) =>
    _CollateralListItem(
      id: (json['id'] as num?)?.toInt(),
      poolId: (json['pool_id'] as num?)?.toInt(),
      coinCode: json['coin_code'] as String?,
      coinName: json['coin_name'] as String?,
      collateralLogo: json['collateral_logo'] as String?,
      balance: json['balance'] as String?,
      hairCut: json['hair_cut'] as String?,
      tradePairCount: (json['trade_pair_count'] as num?)?.toInt(),
      maxHoldVolume: json['max_hold_volume'] as String?,
      traderMaxHoldVolume: json['trader_max_hold_volume'] as String?,
    );

Map<String, dynamic> _$CollateralListItemToJson(_CollateralListItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pool_id': instance.poolId,
      'coin_code': instance.coinCode,
      'coin_name': instance.coinName,
      'collateral_logo': instance.collateralLogo,
      'balance': instance.balance,
      'hair_cut': instance.hairCut,
      'trade_pair_count': instance.tradePairCount,
      'max_hold_volume': instance.maxHoldVolume,
      'trader_max_hold_volume': instance.traderMaxHoldVolume,
    };
