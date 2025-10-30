// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cross_equity_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CrossEquityItem _$CrossEquityItemFromJson(Map<String, dynamic> json) =>
    _CrossEquityItem(
      coinCode: json['coin_code'] as String?,
      crossEquity: json['cross_equity'] as String?,
      crossLeverage: json['cross_leverage'] as String?,
      crossUnpnl: json['cross_unpnl'] as String?,
      crossHealth: json['cross_health'] as String?,
      crossPrices: (json['cross_prices'] as List<dynamic>?)
          ?.map((e) => CrossPrices.fromJson(e as Map<String, dynamic>))
          .toList(),
      crossAvailable: json['cross_available'] as String?,
      isolatedAvailable: json['isolated_available'] as String?,
    );

Map<String, dynamic> _$CrossEquityItemToJson(_CrossEquityItem instance) =>
    <String, dynamic>{
      'coin_code': instance.coinCode,
      'cross_equity': instance.crossEquity,
      'cross_leverage': instance.crossLeverage,
      'cross_unpnl': instance.crossUnpnl,
      'cross_health': instance.crossHealth,
      'cross_prices': instance.crossPrices,
      'cross_available': instance.crossAvailable,
      'isolated_available': instance.isolatedAvailable,
    };

_CrossPrices _$CrossPricesFromJson(Map<String, dynamic> json) => _CrossPrices(
      id: json['id'] as String?,
      liqPrice: json['liq_price'] as String?,
      bkptPrice: json['bkpt_price'] as String?,
      marginType: (json['margin_type'] as num?)?.toInt(),
      mmr: json['mmr'] as String?,
      unpnl: json['unpnl'] as String?,
      unpnlUsd: json['unpnlUsd'] as String?,
    );

Map<String, dynamic> _$CrossPricesToJson(_CrossPrices instance) =>
    <String, dynamic>{
      'id': instance.id,
      'liq_price': instance.liqPrice,
      'bkpt_price': instance.bkptPrice,
      'margin_type': instance.marginType,
      'mmr': instance.mmr,
      'unpnl': instance.unpnl,
      'unpnlUsd': instance.unpnlUsd,
    };
