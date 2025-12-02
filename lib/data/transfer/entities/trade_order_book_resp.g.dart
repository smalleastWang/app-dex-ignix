// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trade_order_book_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TradeOrderBookResp _$TradeOrderBookRespFromJson(Map<String, dynamic> json) =>
    _TradeOrderBookResp(
      pairId: json['pair_id'] as String?,
      buy: (json['buy'] as List<dynamic>?)
          ?.map((e) => (e as List<dynamic>).map((e) => e as String).toList())
          .toList(),
      sell: (json['sell'] as List<dynamic>?)
          ?.map((e) => (e as List<dynamic>).map((e) => e as String).toList())
          .toList(),
    );

Map<String, dynamic> _$TradeOrderBookRespToJson(_TradeOrderBookResp instance) =>
    <String, dynamic>{
      'pair_id': instance.pairId,
      'buy': instance.buy,
      'sell': instance.sell,
    };
