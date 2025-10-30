// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CampaignUser _$CampaignUserFromJson(Map<String, dynamic> json) =>
    _CampaignUser(
      accountId: json['account_id'] as String?,
      stage: (json['stage'] as num?)?.toInt(),
      deposit: json['deposit'] as String?,
      tradeSize: json['trade_size'] as String?,
    );

Map<String, dynamic> _$CampaignUserToJson(_CampaignUser instance) =>
    <String, dynamic>{
      'account_id': instance.accountId,
      'stage': instance.stage,
      'deposit': instance.deposit,
      'trade_size': instance.tradeSize,
    };
