// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rebate_info_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RebateInfoItem _$RebateInfoItemFromJson(Map<String, dynamic> json) =>
    _RebateInfoItem(
      userId: (json['user_id'] as num?)?.toInt(),
      nickname: json['nickname'] as String?,
      inviteCode: json['invite_code'] as String?,
      inviterId: json['inviter_id'] as String?,
      totalRebate: json['total_rebate'] as num?,
      todayRebate: json['today_rebate'] as num?,
      intervalInvited: json['interval_invited'] as num?,
      invitedTraders: json['invited_traders'] as num?,
      profitSharing: json['profit_sharing'] as num?,
      fixedRebateRate: json['fixed_rebate_rate'] as num?,
      totalProfit: json['total_profit'] as num?,
      totalFee: json['total_fee'] as num?,
      rebateLevel: json['rebate_level'] as String?,
      inviteUrl: json['invite_url'] as String?,
      inviteQrCode: json['invite_qr_code'] as String?,
      totalIncome: json['total_income'] as num?,
      withdrawableAmount: json['withdrawable_amount'] as num?,
      totalPoints: json['total_points'] as num?,
      pointBalance: json['point_balance'] as num?,
      todayPoints: json['today_points'] as num?,
    );

Map<String, dynamic> _$RebateInfoItemToJson(_RebateInfoItem instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'nickname': instance.nickname,
      'invite_code': instance.inviteCode,
      'inviter_id': instance.inviterId,
      'total_rebate': instance.totalRebate,
      'today_rebate': instance.todayRebate,
      'interval_invited': instance.intervalInvited,
      'invited_traders': instance.invitedTraders,
      'profit_sharing': instance.profitSharing,
      'fixed_rebate_rate': instance.fixedRebateRate,
      'total_profit': instance.totalProfit,
      'total_fee': instance.totalFee,
      'rebate_level': instance.rebateLevel,
      'invite_url': instance.inviteUrl,
      'invite_qr_code': instance.inviteQrCode,
      'total_income': instance.totalIncome,
      'withdrawable_amount': instance.withdrawableAmount,
      'total_points': instance.totalPoints,
      'point_balance': instance.pointBalance,
      'today_points': instance.todayPoints,
    };
