// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rebate_list_item_v3.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RebateListItemV3 _$RebateListItemV3FromJson(Map<String, dynamic> json) =>
    _RebateListItemV3(
      time: json['time'] as String?,
      accountId: json['account_id'] as String?,
      nickname: json['nickname'] as String?,
      source: json['source'] as num?,
      rebateRate: json['rebate_rate'] as num?,
      coinPrice: json['coin_price'] as num?,
      volumeOfBusiness: (json['volume_of_business'] as num?)?.toInt(),
      totalFee: json['total_fee'] as num?,
      totalProfit: json['total_profit'] as num?,
      earnPoint: json['earn_point'] as num?,
      rebateAmount: json['rebate_amount'] as num?,
    );

Map<String, dynamic> _$RebateListItemV3ToJson(_RebateListItemV3 instance) =>
    <String, dynamic>{
      'time': instance.time,
      'account_id': instance.accountId,
      'nickname': instance.nickname,
      'source': instance.source,
      'rebate_rate': instance.rebateRate,
      'coin_price': instance.coinPrice,
      'volume_of_business': instance.volumeOfBusiness,
      'total_fee': instance.totalFee,
      'total_profit': instance.totalProfit,
      'earn_point': instance.earnPoint,
      'rebate_amount': instance.rebateAmount,
    };
