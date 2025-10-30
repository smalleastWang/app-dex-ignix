// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rebate_info_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RebateInfoItem _$RebateInfoItemFromJson(Map<String, dynamic> json) =>
    _RebateInfoItem(
      accountId: json['account_id'] as String?,
      referralCode: json['referral_code'] as String?,
      referrerId: json['referrer_id'] as String?,
      rebateAgentLevel: (json['rebate_agent_level'] as num?)?.toInt(),
      rebateAgent0: json['rebate_agent_0'] as bool?,
      tradersReferred: (json['traders_referred'] as num?)?.toInt(),
      myTeams: (json['my_teams'] as num?)?.toInt(),
      totalEarning: json['total_earning'] as String?,
      myPoolTvl: json['my_pool_tvl'] as String?,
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
      referralData: json['referral_data'] == null
          ? null
          : ReferralData.fromJson(
              json['referral_data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RebateInfoItemToJson(_RebateInfoItem instance) =>
    <String, dynamic>{
      'account_id': instance.accountId,
      'referral_code': instance.referralCode,
      'referrer_id': instance.referrerId,
      'rebate_agent_level': instance.rebateAgentLevel,
      'rebate_agent_0': instance.rebateAgent0,
      'traders_referred': instance.tradersReferred,
      'my_teams': instance.myTeams,
      'total_earning': instance.totalEarning,
      'my_pool_tvl': instance.myPoolTvl,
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
      'referral_data': instance.referralData,
    };

_ReferralData _$ReferralDataFromJson(Map<String, dynamic> json) =>
    _ReferralData(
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

Map<String, dynamic> _$ReferralDataToJson(_ReferralData instance) =>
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
