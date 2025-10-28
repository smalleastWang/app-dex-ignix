// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trade_fill_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TradeFillItem _$TradeFillItemFromJson(Map<String, dynamic> json) =>
    _TradeFillItem(
      id: json['id'] as String?,
      poolId: (json['pool_id'] as num?)?.toInt(),
      pairId: json['pair_id'] as String?,
      symbol: json['symbol'] as String?,
      pairLogo: json['pair_logo'] as String?,
      coinCode: json['coin_code'] as String?,
      coinName: json['coin_name'] as String?,
      coinLogo: json['coin_logo'] as String?,
      accountId: json['account_id'] as String?,
      leverage: json['leverage'] as String?,
      orderWay: (json['order_way'] as num?)?.toInt(),
      feeMode: (json['fee_mode'] as num?)?.toInt(),
      viewType: json['view_type'] as String?,
      entryPrice: json['entry_price'] as String?,
      makerCoin: json['maker_coin'] as String?,
      makerCoinName: json['maker_coin_name'] as String?,
      donePrice: json['done_price'] as String?,
      doneVol: json['done_vol'] as String?,
      doneVolUsd: json['done_vol_usd'] as String?,
      doneAmount: json['done_amount'] as String?,
      doneSize: json['done_size'] as String?,
      sharePnl: json['share_pnl'] as String?,
      donePnl: json['done_pnl'] as String?,
      donePnlUsd: json['done_pnl_usd'] as String?,
      doneFee: json['done_fee'] as String?,
      fundingFee: json['funding_fee'] as String?,
      slFee: json['sl_fee'] as String?,
      makerSlFee: json['maker_sl_fee'] as String?,
      coinPrice: json['coin_price'] as String?,
      feeSavedUsd: json['fee_saved_usd'] as String?,
      liqPrice: json['liq_price'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$TradeFillItemToJson(_TradeFillItem instance) =>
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
      'leverage': instance.leverage,
      'order_way': instance.orderWay,
      'fee_mode': instance.feeMode,
      'view_type': instance.viewType,
      'entry_price': instance.entryPrice,
      'maker_coin': instance.makerCoin,
      'maker_coin_name': instance.makerCoinName,
      'done_price': instance.donePrice,
      'done_vol': instance.doneVol,
      'done_vol_usd': instance.doneVolUsd,
      'done_amount': instance.doneAmount,
      'done_size': instance.doneSize,
      'share_pnl': instance.sharePnl,
      'done_pnl': instance.donePnl,
      'done_pnl_usd': instance.donePnlUsd,
      'done_fee': instance.doneFee,
      'funding_fee': instance.fundingFee,
      'sl_fee': instance.slFee,
      'maker_sl_fee': instance.makerSlFee,
      'coin_price': instance.coinPrice,
      'fee_saved_usd': instance.feeSavedUsd,
      'liq_price': instance.liqPrice,
      'created_at': instance.createdAt,
    };
