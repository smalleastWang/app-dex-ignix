// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invitee_list_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InviteeListItem _$InviteeListItemFromJson(Map<String, dynamic> json) =>
    _InviteeListItem(
      accountId: json['account_id'] as String?,
      userName: json['user_name'] as String?,
      inviteeNick: json['invitee_nick'] as String?,
      userLogo: json['user_logo'] as String?,
      invitationTime: json['invitation_time'] as String?,
      rebateAgentLevel: (json['rebate_agent_level'] as num?)?.toInt(),
      rebateAgent0: json['rebate_agent_0'] as bool?,
      personalTeams: (json['personal_teams'] as num?)?.toInt(),
      personalReferredCount: (json['personal_referred_count'] as num?)?.toInt(),
      personalPoolTvl: json['personal_pool_tvl'] as String?,
      personalEarning: json['personal_earning'] as String?,
      personalData: json['personal_data'] == null
          ? null
          : PersonalData.fromJson(
              json['personal_data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$InviteeListItemToJson(_InviteeListItem instance) =>
    <String, dynamic>{
      'account_id': instance.accountId,
      'user_name': instance.userName,
      'invitee_nick': instance.inviteeNick,
      'user_logo': instance.userLogo,
      'invitation_time': instance.invitationTime,
      'rebate_agent_level': instance.rebateAgentLevel,
      'rebate_agent_0': instance.rebateAgent0,
      'personal_teams': instance.personalTeams,
      'personal_referred_count': instance.personalReferredCount,
      'personal_pool_tvl': instance.personalPoolTvl,
      'personal_earning': instance.personalEarning,
      'personal_data': instance.personalData,
    };

_PersonalData _$PersonalDataFromJson(Map<String, dynamic> json) =>
    _PersonalData(
      splitRate: json['split_rate'] as String?,
      splitAmount: json['split_amount'] as String?,
      rebateRateFlat: json['rebate_rate_flat'] as String?,
      rebateRateShare: json['rebate_rate_share'] as String?,
      totalDeposit: json['total_deposit'] as String?,
      totalFlatFee: json['total_flat_fee'] as String?,
      totalVolumeFlat: json['total_volume_flat'] as String?,
      totalVolumeShare: json['total_volume_share'] as String?,
      totalProfitShare: json['total_profit_share'] as String?,
      totalRebateFlat: json['total_rebate_flat'] as String?,
      totalRebateShare: json['total_rebate_share'] as String?,
    );

Map<String, dynamic> _$PersonalDataToJson(_PersonalData instance) =>
    <String, dynamic>{
      'split_rate': instance.splitRate,
      'split_amount': instance.splitAmount,
      'rebate_rate_flat': instance.rebateRateFlat,
      'rebate_rate_share': instance.rebateRateShare,
      'total_deposit': instance.totalDeposit,
      'total_flat_fee': instance.totalFlatFee,
      'total_volume_flat': instance.totalVolumeFlat,
      'total_volume_share': instance.totalVolumeShare,
      'total_profit_share': instance.totalProfitShare,
      'total_rebate_flat': instance.totalRebateFlat,
      'total_rebate_share': instance.totalRebateShare,
    };
