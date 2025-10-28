// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_pairs_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HomePairsItem _$HomePairsItemFromJson(Map<String, dynamic> json) =>
    _HomePairsItem(
      pairId: json['pair_id'] as String?,
      pairName: json['pair_name'] as String?,
      baseToken: json['base_token'] as String?,
      lastPrice: json['last_price'] as String?,
      change24H: json['change_24_h'] as String?,
      chartPoints: (json['chart_points'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$HomePairsItemToJson(_HomePairsItem instance) =>
    <String, dynamic>{
      'pair_id': instance.pairId,
      'pair_name': instance.pairName,
      'base_token': instance.baseToken,
      'last_price': instance.lastPrice,
      'change_24_h': instance.change24H,
      'chart_points': instance.chartPoints,
    };
