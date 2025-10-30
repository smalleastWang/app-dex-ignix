// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assets_record_by_actions_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AssetsRecordByActionsItem _$AssetsRecordByActionsItemFromJson(
        Map<String, dynamic> json) =>
    _AssetsRecordByActionsItem(
      accountId: (json['account_id'] as num?)?.toInt(),
      action: (json['action'] as num?)?.toInt(),
      coinCode: json['coin_code'] as String?,
      amount: json['amount'] as String?,
      createdAt: json['created_at'] as String?,
      status: (json['status'] as num?)?.toInt(),
      coinName: json['coin_name'] as String?,
      logo: json['logo'] as String?,
      extra: json['extra'] as String?,
    );

Map<String, dynamic> _$AssetsRecordByActionsItemToJson(
        _AssetsRecordByActionsItem instance) =>
    <String, dynamic>{
      'account_id': instance.accountId,
      'action': instance.action,
      'coin_code': instance.coinCode,
      'amount': instance.amount,
      'created_at': instance.createdAt,
      'status': instance.status,
      'coin_name': instance.coinName,
      'logo': instance.logo,
      'extra': instance.extra,
    };
