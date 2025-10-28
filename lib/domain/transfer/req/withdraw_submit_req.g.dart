// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withdraw_submit_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WithdrawSubmitReq _$WithdrawSubmitReqFromJson(Map<String, dynamic> json) =>
    _WithdrawSubmitReq(
      symbol: json['symbol'] as String?,
      amount: json['amount'] as String?,
      chainId: (json['chain_id'] as num?)?.toInt(),
      targetAddress: json['target_address'] as String?,
      comment: json['comment'] as String?,
    );

Map<String, dynamic> _$WithdrawSubmitReqToJson(_WithdrawSubmitReq instance) =>
    <String, dynamic>{
      'symbol': instance.symbol,
      'amount': instance.amount,
      'chain_id': instance.chainId,
      'target_address': instance.targetAddress,
      'comment': instance.comment,
    };
