// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rebate_list_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RebateListItem _$RebateListItemFromJson(Map<String, dynamic> json) =>
    _RebateListItem(
      id: json['id'] as String?,
      accountId: json['account_id'] as String?,
      userName: json['user_name'] as String?,
      coinCode: json['coin_code'] as String?,
      coinName: json['coin_name'] as String?,
      coinPrice: json['coin_price'] as String?,
      feeMode: (json['fee_mode'] as num?)?.toInt(),
      rebateRate: json['rebate_rate'] as String?,
      tradeSize: json['trade_size'] as String?,
      tradePnl: json['trade_pnl'] as String?,
      tradePnlShare: json['trade_pnl_share'] as String?,
      tradeFeeFlat: json['trade_fee_flat'] as String?,
      tradeFeeUsd: json['trade_fee_usd'] as String?,
      rebate: json['rebate'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$RebateListItemToJson(_RebateListItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'account_id': instance.accountId,
      'user_name': instance.userName,
      'coin_code': instance.coinCode,
      'coin_name': instance.coinName,
      'coin_price': instance.coinPrice,
      'fee_mode': instance.feeMode,
      'rebate_rate': instance.rebateRate,
      'trade_size': instance.tradeSize,
      'trade_pnl': instance.tradePnl,
      'trade_pnl_share': instance.tradePnlShare,
      'trade_fee_flat': instance.tradeFeeFlat,
      'trade_fee_usd': instance.tradeFeeUsd,
      'rebate': instance.rebate,
      'created_at': instance.createdAt,
    };
