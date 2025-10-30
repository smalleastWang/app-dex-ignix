// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_trade_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PublicTradeItem _$PublicTradeItemFromJson(Map<String, dynamic> json) =>
    _PublicTradeItem(
      id: json['id'] as String,
      poolId: (json['pool_id'] as num?)?.toInt(),
      pairId: json['pair_id'] as String?,
      address: json['address'] as String?,
      symbol: json['symbol'] as String?,
      pairLogo: json['pair_logo'] as String?,
      coinCode: json['coin_code'] as String?,
      coinName: json['coin_name'] as String?,
      coinLogo: json['coin_logo'] as String?,
      userName: json['user_name'] as String?,
      accountId: json['account_id'] as String?,
      leverage: json['leverage'] as String?,
      orderWay: (json['order_way'] as num?)?.toInt(),
      feeMode: (json['fee_mode'] as num?)?.toInt(),
      marginType: (json['margin_type'] as num?)?.toInt(),
      viewType: json['view_type'] as String?,
      entryPrice: json['entry_price'] as String?,
      makerCoin: json['maker_coin'] as String?,
      makerCoinName: json['maker_coin_name'] as String?,
      donePrice: json['done_price'] as String?,
      doneVol: json['done_vol'] as String?,
      doneVolUsd: json['done_vol_usd'] as String?,
      doneAmount: json['done_amount'] as String?,
      doneSize: json['done_size'] as String?,
      donePnl: json['done_pnl'] as String?,
      donePnlUsd: json['done_pnl_usd'] as String?,
      doneFee: json['done_fee'] as String?,
      fundingFee: json['funding_fee'] as String?,
      coinPrice: json['coin_price'] as String?,
      createdAt: json['created_at'] as String?,
      orderPrice: json['order_price'] as String?,
      roe: json['roe'] as String?,
    );

Map<String, dynamic> _$PublicTradeItemToJson(_PublicTradeItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pool_id': instance.poolId,
      'pair_id': instance.pairId,
      'address': instance.address,
      'symbol': instance.symbol,
      'pair_logo': instance.pairLogo,
      'coin_code': instance.coinCode,
      'coin_name': instance.coinName,
      'coin_logo': instance.coinLogo,
      'user_name': instance.userName,
      'account_id': instance.accountId,
      'leverage': instance.leverage,
      'order_way': instance.orderWay,
      'fee_mode': instance.feeMode,
      'margin_type': instance.marginType,
      'view_type': instance.viewType,
      'entry_price': instance.entryPrice,
      'maker_coin': instance.makerCoin,
      'maker_coin_name': instance.makerCoinName,
      'done_price': instance.donePrice,
      'done_vol': instance.doneVol,
      'done_vol_usd': instance.doneVolUsd,
      'done_amount': instance.doneAmount,
      'done_size': instance.doneSize,
      'done_pnl': instance.donePnl,
      'done_pnl_usd': instance.donePnlUsd,
      'done_fee': instance.doneFee,
      'funding_fee': instance.fundingFee,
      'coin_price': instance.coinPrice,
      'created_at': instance.createdAt,
      'order_price': instance.orderPrice,
      'roe': instance.roe,
    };
