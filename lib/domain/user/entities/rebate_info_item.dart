import 'package:freezed_annotation/freezed_annotation.dart';
part 'rebate_info_item.freezed.dart';
part 'rebate_info_item.g.dart';

@freezed
abstract class RebateInfoItem with _$RebateInfoItem {
  const factory RebateInfoItem({
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'referral_code') String? referralCode,
    @JsonKey(name: 'referrer_id') String? referrerId,
    @JsonKey(name: 'rebate_agent_level') int? rebateAgentLevel,
    @JsonKey(name: 'rebate_agent_0') bool? rebateAgent0,
    @JsonKey(name: 'traders_referred') int? tradersReferred,
    @JsonKey(name: 'my_teams') int? myTeams,
    @JsonKey(name: 'total_earning') String? totalEarning,
    @JsonKey(name: 'my_pool_tvl') String? myPoolTvl,
    @JsonKey(name: 'split_rate') String? splitRate,
    @JsonKey(name: 'split_amount') String? splitAmount,
    @JsonKey(name: 'rebate_rate_flat') String? rebateRateFlat,
    @JsonKey(name: 'rebate_rate_share') String? rebateRateShare,
    @JsonKey(name: 'total_deposit') String? totalDeposit,
    @JsonKey(name: 'total_flat_fee') String? totalFlatFee,
    @JsonKey(name: 'total_volume_flat') String? totalVolumeFlat,
    @JsonKey(name: 'total_volume_share') String? totalVolumeShare,
    @JsonKey(name: 'total_profit_share') String? totalProfitShare,
    @JsonKey(name: 'total_rebate_flat') String? totalRebateFlat,
    @JsonKey(name: 'total_rebate_share') String? totalRebateShare,
    @JsonKey(name: 'referral_data') ReferralData? referralData,
  }) = _RebateInfoItem;

  factory RebateInfoItem.fromJson(Map<String, Object?> json) =>
      _$RebateInfoItemFromJson(json);
}

@freezed
abstract class ReferralData with _$ReferralData {
  const factory ReferralData({
    @JsonKey(name: 'split_rate') String? splitRate,
    @JsonKey(name: 'split_amount') String? splitAmount,
    @JsonKey(name: 'rebate_rate_flat') String? rebateRateFlat,
    @JsonKey(name: 'rebate_rate_share') String? rebateRateShare,
    @JsonKey(name: 'total_deposit') String? totalDeposit,
    @JsonKey(name: 'total_flat_fee') String? totalFlatFee,
    @JsonKey(name: 'total_volume_flat') String? totalVolumeFlat,
    @JsonKey(name: 'total_volume_share') String? totalVolumeShare,
    @JsonKey(name: 'total_profit_share') String? totalProfitShare,
    @JsonKey(name: 'total_rebate_flat') String? totalRebateFlat,
    @JsonKey(name: 'total_rebate_share') String? totalRebateShare,
  }) = _ReferralData;

  factory ReferralData.fromJson(Map<String, Object?> json) =>
      _$ReferralDataFromJson(json);
}
