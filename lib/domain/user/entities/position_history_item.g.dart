// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'position_history_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PositionHistoryItem _$PositionHistoryItemFromJson(Map<String, dynamic> json) =>
    _PositionHistoryItem(
      id: json['id'] as String?,
      poolId: (json['pool_id'] as num?)?.toInt(),
      pairId: json['pair_id'] as String?,
      symbol: json['symbol'] as String?,
      pairLogo: json['pair_logo'] as String?,
      coinCode: json['coin_code'] as String?,
      coinName: json['coin_name'] as String?,
      coinLogo: json['coin_logo'] as String?,
      accountId: json['account_id'] as String?,
      side: (json['side'] as num?)?.toInt(),
      feeMode: (json['fee_mode'] as num?)?.toInt(),
      marginType: (json['margin_type'] as num?)?.toInt(),
      posMode: (json['pos_mode'] as num?)?.toInt(),
      leverage: json['leverage'] as String?,
      im: json['im'] as String?,
      status: (json['status'] as num?)?.toInt(),
      realizePnl: json['realize_pnl'] as String?,
      realizePnlUsd: json['realize_pnl_usd'] as String?,
      roe: json['roe'] as String?,
      entryPrice: json['entry_price'] as String?,
      openMaxSize: json['open_max_size'] as String?,
      exitPrice: json['exit_price'] as String?,
      closedSize: json['closed_size'] as String?,
      closedAt: json['closed_at'] as String?,
      createdAt: json['created_at'] as String?,
      makerCoin: json['maker_coin'] as String?,
      makerCoinName: json['maker_coin_name'] as String?,
      makerCoinLogo: json['maker_coin_logo'] as String?,
      makerCoinPnl: json['maker_coin_pnl'] as String?,
    );

Map<String, dynamic> _$PositionHistoryItemToJson(
        _PositionHistoryItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pool_id': instance.poolId,
      'pair_id': instance.pairId,
      'symbol': instance.symbol,
      'pair_logo': instance.pairLogo,
      'coin_code': instance.coinCode,
      'coin_name': instance.coinName,
      'coin_logo': instance.coinLogo,
      'account_id': instance.accountId,
      'side': instance.side,
      'fee_mode': instance.feeMode,
      'margin_type': instance.marginType,
      'pos_mode': instance.posMode,
      'leverage': instance.leverage,
      'im': instance.im,
      'status': instance.status,
      'realize_pnl': instance.realizePnl,
      'realize_pnl_usd': instance.realizePnlUsd,
      'roe': instance.roe,
      'entry_price': instance.entryPrice,
      'open_max_size': instance.openMaxSize,
      'exit_price': instance.exitPrice,
      'closed_size': instance.closedSize,
      'closed_at': instance.closedAt,
      'created_at': instance.createdAt,
      'maker_coin': instance.makerCoin,
      'maker_coin_name': instance.makerCoinName,
      'maker_coin_logo': instance.makerCoinLogo,
      'maker_coin_pnl': instance.makerCoinPnl,
    };
