// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_rank_trade_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PublicRankTradeItem _$PublicRankTradeItemFromJson(Map<String, dynamic> json) =>
    _PublicRankTradeItem(
      id: json['id'] as String?,
      pairId: json['pair_id'] as String?,
      userName: json['user_name'] as String?,
      orderWay: (json['order_way'] as num?)?.toInt(),
      pairLogo: json['pair_logo'] as String?,
      symbol: json['symbol'] as String?,
      coinName: json['coin_name'] as String?,
      leverage: json['leverage'] as String?,
      doneAmount: json['done_amount'] as String?,
      doneSize: json['done_size'] as String?,
      coinLogo: json['coin_logo'] as String?,
      doneVol: json['done_vol'] as String?,
      doneVolUsd: json['done_vol_usd'] as String?,
      entryPrice: json['entry_price'] as String?,
      donePrice: json['done_price'] as String?,
      donePnl: json['done_pnl'] as String?,
      donePnlUsd: json['done_pnl_usd'] as String?,
      roe: json['roe'] as String?,
    );

Map<String, dynamic> _$PublicRankTradeItemToJson(
        _PublicRankTradeItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pair_id': instance.pairId,
      'user_name': instance.userName,
      'order_way': instance.orderWay,
      'pair_logo': instance.pairLogo,
      'symbol': instance.symbol,
      'coin_name': instance.coinName,
      'leverage': instance.leverage,
      'done_amount': instance.doneAmount,
      'done_size': instance.doneSize,
      'coin_logo': instance.coinLogo,
      'done_vol': instance.doneVol,
      'done_vol_usd': instance.doneVolUsd,
      'entry_price': instance.entryPrice,
      'done_price': instance.donePrice,
      'done_pnl': instance.donePnl,
      'done_pnl_usd': instance.donePnlUsd,
      'roe': instance.roe,
    };
