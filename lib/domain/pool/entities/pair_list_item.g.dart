// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pair_list_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PairListItem _$PairListItemFromJson(Map<String, dynamic> json) =>
    _PairListItem(
      pairId: json['pair_id'] as String?,
      baseToken: json['base_token'] as String?,
      quoteToken: json['quote_token'] as String?,
      baseTokenLogo: json['base_token_logo'] as String?,
      baseTokenName: json['base_token_name'] as String?,
      volume24h: json['volume_24h'] as String?,
      price: json['price'] as String?,
      c: json['c'] as String?,
      maxLeverage: (json['max_leverage'] as num?)?.toInt(),
      avgOrderBookFee: json['avg_order_book_fee'] as String?,
      fundingFeeInterval: (json['funding_fee_interval'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      ff: json['ff'] as String? ?? "0",
    );

Map<String, dynamic> _$PairListItemToJson(_PairListItem instance) =>
    <String, dynamic>{
      'pair_id': instance.pairId,
      'base_token': instance.baseToken,
      'quote_token': instance.quoteToken,
      'base_token_logo': instance.baseTokenLogo,
      'base_token_name': instance.baseTokenName,
      'volume_24h': instance.volume24h,
      'price': instance.price,
      'c': instance.c,
      'max_leverage': instance.maxLeverage,
      'avg_order_book_fee': instance.avgOrderBookFee,
      'funding_fee_interval': instance.fundingFeeInterval,
      'created_at': instance.createdAt,
      'ff': instance.ff,
    };
