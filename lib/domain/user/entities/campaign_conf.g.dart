// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_conf.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CampaignConf _$CampaignConfFromJson(Map<String, dynamic> json) =>
    _CampaignConf(
      beginTime: json['begin_time'] as String?,
      endTime: json['end_time'] as String?,
      stages: (json['stages'] as List<dynamic>?)
          ?.map((e) => Stages.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CampaignConfToJson(_CampaignConf instance) =>
    <String, dynamic>{
      'begin_time': instance.beginTime,
      'end_time': instance.endTime,
      'stages': instance.stages,
    };

_Stages _$StagesFromJson(Map<String, dynamic> json) => _Stages(
      stage: (json['stage'] as num?)?.toInt(),
      deposit: json['deposit'] as String?,
      trade: json['trade'] == null
          ? null
          : Trade.fromJson(json['trade'] as Map<String, dynamic>),
      voucherAmount: json['voucher_amount'] as String?,
    );

Map<String, dynamic> _$StagesToJson(_Stages instance) => <String, dynamic>{
      'stage': instance.stage,
      'deposit': instance.deposit,
      'trade': instance.trade,
      'voucher_amount': instance.voucherAmount,
    };

_Trade _$TradeFromJson(Map<String, dynamic> json) => _Trade(
      count: (json['count'] as num?)?.toInt(),
      amount: json['amount'] as String?,
    );

Map<String, dynamic> _$TradeToJson(_Trade instance) => <String, dynamic>{
      'count': instance.count,
      'amount': instance.amount,
    };
