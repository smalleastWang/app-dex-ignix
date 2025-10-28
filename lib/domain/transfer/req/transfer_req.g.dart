// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TransferReq _$TransferReqFromJson(Map<String, dynamic> json) => _TransferReq(
      amount: json['amount'] as String,
      coinCode: json['coin_code'] as String,
      fromAccountId: json['from_account_id'] as String,
      toAccountId: json['to_account_id'] as String,
    );

Map<String, dynamic> _$TransferReqToJson(_TransferReq instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'coin_code': instance.coinCode,
      'from_account_id': instance.fromAccountId,
      'to_account_id': instance.toAccountId,
    };
