// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_asset_form_web_socket.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserAssetFormWebSocket _$UserAssetFormWebSocketFromJson(
        Map<String, dynamic> json) =>
    _UserAssetFormWebSocket(
      availableBalance: json['available_balance'] as String?,
      freezeBalance: json['freeze_balance'] as String?,
      coinCode: json['coin_code'] as String?,
      changeType: (json['change_type'] as num?)?.toInt(),
      benefitAmount: json['benefit_amount'] as String?,
      changeTs: (json['change_ts'] as num?)?.toInt(),
      sourceId: (json['source_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$UserAssetFormWebSocketToJson(
        _UserAssetFormWebSocket instance) =>
    <String, dynamic>{
      'available_balance': instance.availableBalance,
      'freeze_balance': instance.freezeBalance,
      'coin_code': instance.coinCode,
      'change_type': instance.changeType,
      'benefit_amount': instance.benefitAmount,
      'change_ts': instance.changeTs,
      'source_id': instance.sourceId,
    };
