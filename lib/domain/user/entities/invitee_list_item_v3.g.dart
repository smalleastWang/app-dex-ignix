// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invitee_list_item_v3.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InviteeListItemV3 _$InviteeListItemV3FromJson(Map<String, dynamic> json) =>
    _InviteeListItemV3(
      accountId: json['account_id'] as String?,
      nickname: json['nickname'] as String?,
      createdAt: json['createdAt'] as String?,
      totalFee: json['total_fee'] as String?,
      totalProfit: json['total_profit'] as String?,
      totalRebate: (json['total_rebate'] as num?)?.toInt(),
    );

Map<String, dynamic> _$InviteeListItemV3ToJson(_InviteeListItemV3 instance) =>
    <String, dynamic>{
      'account_id': instance.accountId,
      'nickname': instance.nickname,
      'createdAt': instance.createdAt,
      'total_fee': instance.totalFee,
      'total_profit': instance.totalProfit,
      'total_rebate': instance.totalRebate,
    };
