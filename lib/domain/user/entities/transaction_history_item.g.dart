// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_history_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransactionHistoryItem _$TransactionHistoryItemFromJson(
        Map<String, dynamic> json) =>
    _TransactionHistoryItem(
      id: json['id'] as String?,
      poolId: (json['pool_id'] as num?)?.toInt(),
      pairId: json['pair_id'] as String?,
      orderWay: (json['order_way'] as num?)?.toInt(),
      symbol: json['symbol'] as String?,
      pairLogo: json['pair_logo'] as String?,
      shareRate: json['share_rate'] as String?,
      pairProfitSize: json['pair_profit_size'] as String?,
      size: json['size'] as String?,
      leverage: json['leverage'] as String?,
      entryPrice: json['entry_price'] as String?,
      donePnl: json['done_pnl'] as String?,
      sharePnl: json['share_pnl'] as String?,
      feeMode: (json['fee_mode'] as num?)?.toInt(),
      accountId: json['account_id'] as String?,
      action: (json['action'] as num?)?.toInt(),
      coinCode: json['coin_code'] as String?,
      coinName: json['coin_name'] as String?,
      coinLogo: json['coin_logo'] as String?,
      coinPrice: json['coin_price'] as String?,
      amount: json['amount'] as String?,
      availableBalance: json['available_balance'] as String?,
      createdAt: json['created_at'] as String?,
      orderMode: (json['order_mode'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TransactionHistoryItemToJson(
        _TransactionHistoryItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pool_id': instance.poolId,
      'pair_id': instance.pairId,
      'order_way': instance.orderWay,
      'symbol': instance.symbol,
      'pair_logo': instance.pairLogo,
      'share_rate': instance.shareRate,
      'pair_profit_size': instance.pairProfitSize,
      'size': instance.size,
      'leverage': instance.leverage,
      'entry_price': instance.entryPrice,
      'done_pnl': instance.donePnl,
      'share_pnl': instance.sharePnl,
      'fee_mode': instance.feeMode,
      'account_id': instance.accountId,
      'action': instance.action,
      'coin_code': instance.coinCode,
      'coin_name': instance.coinName,
      'coin_logo': instance.coinLogo,
      'coin_price': instance.coinPrice,
      'amount': instance.amount,
      'available_balance': instance.availableBalance,
      'created_at': instance.createdAt,
      'order_mode': instance.orderMode,
    };
