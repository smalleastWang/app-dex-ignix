import 'package:freezed_annotation/freezed_annotation.dart';
part 'invitee_list_item.freezed.dart';
part 'invitee_list_item.g.dart';

@freezed
abstract class InviteeListItem with _$InviteeListItem {
  const factory InviteeListItem({
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'invitee_nick') String? inviteeNick,
    @JsonKey(name: 'user_logo') String? userLogo,
    @JsonKey(name: 'invitation_time') String? invitationTime,
    @JsonKey(name: 'rebate_agent_level') int? rebateAgentLevel,
    @JsonKey(name: 'rebate_agent_0') bool? rebateAgent0,
    @JsonKey(name: 'personal_teams') int? personalTeams,
    @JsonKey(name: 'personal_referred_count') int? personalReferredCount,
    @JsonKey(name: 'personal_pool_tvl') String? personalPoolTvl,
    @JsonKey(name: 'personal_earning') String? personalEarning,
    @JsonKey(name: 'personal_data') PersonalData? personalData,
  }) = _InviteeListItem;

  factory InviteeListItem.fromJson(Map<String, Object?> json) =>
      _$InviteeListItemFromJson(json);
}

@freezed
abstract class PersonalData with _$PersonalData {
  const factory PersonalData({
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
  }) = _PersonalData;

  factory PersonalData.fromJson(Map<String, Object?> json) =>
      _$PersonalDataFromJson(json);
}
