// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pair_profit_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PairProfitItem _$PairProfitItemFromJson(Map<String, dynamic> json) =>
    _PairProfitItem(
      pairId: json['pair_id'] as String?,
      symbol: json['symbol'] as String?,
      pairLogo: json['pair_logo'] as String?,
      totalSize: json['total_size'] as String?,
      shareProfit: json['share_profit'] as String?,
      feeRate: json['fee_rate'] as String?,
      feeSaved: json['fee_saved'] as String?,
    );

Map<String, dynamic> _$PairProfitItemToJson(_PairProfitItem instance) =>
    <String, dynamic>{
      'pair_id': instance.pairId,
      'symbol': instance.symbol,
      'pair_logo': instance.pairLogo,
      'total_size': instance.totalSize,
      'share_profit': instance.shareProfit,
      'fee_rate': instance.feeRate,
      'fee_saved': instance.feeSaved,
    };
