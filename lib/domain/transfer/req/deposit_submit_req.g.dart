// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deposit_submit_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DepositSubmitReq _$DepositSubmitReqFromJson(Map<String, dynamic> json) =>
    _DepositSubmitReq(
      list: (json['chain_coin_list'] as List<dynamic>)
          .map((e) => ChainCoinReq.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DepositSubmitReqToJson(_DepositSubmitReq instance) =>
    <String, dynamic>{
      'chain_coin_list': instance.list,
    };

_ChainCoinReq _$ChainCoinReqFromJson(Map<String, dynamic> json) =>
    _ChainCoinReq(
      chainId: (json['chain_id'] as num).toInt(),
      coinCode: json['coin_code'] as String,
    );

Map<String, dynamic> _$ChainCoinReqToJson(_ChainCoinReq instance) =>
    <String, dynamic>{
      'chain_id': instance.chainId,
      'coin_code': instance.coinCode,
    };
