// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cross_equities_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CrossEquitiesItem _$CrossEquitiesItemFromJson(Map<String, dynamic> json) =>
    _CrossEquitiesItem(
      coinCode: json['coin_code'] as String?,
      crossEquity: json['cross_equity'] as String?,
      crossLeverage: json['cross_leverage'] as String?,
      crossUnpnl: json['cross_unpnl'] as String?,
      crossHealth: json['cross_health'] as String?,
    );

Map<String, dynamic> _$CrossEquitiesItemToJson(_CrossEquitiesItem instance) =>
    <String, dynamic>{
      'coin_code': instance.coinCode,
      'cross_equity': instance.crossEquity,
      'cross_leverage': instance.crossLeverage,
      'cross_unpnl': instance.crossUnpnl,
      'cross_health': instance.crossHealth,
    };
