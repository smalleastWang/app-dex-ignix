// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assets_record_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AssetsRecordItem _$AssetsRecordItemFromJson(Map<String, dynamic> json) =>
    _AssetsRecordItem(
      accountId: (json['account_id'] as num?)?.toInt(),
      action: (json['action'] as num?)?.toInt(),
      coinCode: json['coin_code'] as String?,
      amount: json['amount'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      status: (json['status'] as num?)?.toInt(),
      id: json['id'] as String?,
      chainId: (json['chain_id'] as num?)?.toInt(),
      fromAddress: json['from_address'] as String?,
      toAddress: json['to_address'] as String?,
      fee: json['fee'] as String?,
      coinName: json['coin_name'] as String?,
      logo: json['logo'] as String?,
    );

Map<String, dynamic> _$AssetsRecordItemToJson(_AssetsRecordItem instance) =>
    <String, dynamic>{
      'account_id': instance.accountId,
      'action': instance.action,
      'coin_code': instance.coinCode,
      'amount': instance.amount,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'status': instance.status,
      'id': instance.id,
      'chain_id': instance.chainId,
      'from_address': instance.fromAddress,
      'to_address': instance.toAddress,
      'fee': instance.fee,
      'coin_name': instance.coinName,
      'logo': instance.logo,
    };
