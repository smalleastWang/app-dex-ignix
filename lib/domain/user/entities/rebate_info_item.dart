import 'package:freezed_annotation/freezed_annotation.dart';
part 'rebate_info_item.freezed.dart';
part 'rebate_info_item.g.dart';

@freezed
abstract class RebateInfoItem with _$RebateInfoItem {
  const factory RebateInfoItem({
    // {
    //   "user_id": 134,
    //   "nickname": "IGNIX_134",
    //   "invite_code": "",
    //   "inviter_id": "",
    //   "total_rebate": 0,
    //   "today_rebate": 0,
    //   "interval_invited": 0,
    //   "invited_traders": 0,
    //   "profit_sharing": 30,
    //   "fixed_rebate_rate": 30,
    //   "total_profit": 0,
    //   "total_fee": 0,
    //   "rebate_level": "V1",
    //   "invite_url": "",
    //   "invite_qr_code": "",
    //   "total_income": 200,
    //   "withdrawable_amount": 200,
    //   "total_points": 200,
    //   "point_balance": 200,
    //   "today_points": 0
    // }
    @JsonKey(name: 'user_id') int? userId,
    @JsonKey(name: 'nickname') String? nickname,
    @JsonKey(name: 'invite_code') String? inviteCode,
    @JsonKey(name: 'inviter_id') String? inviterId,
    @JsonKey(name: 'total_rebate') num? totalRebate,
    @JsonKey(name: 'today_rebate') num? todayRebate,
    @JsonKey(name: 'interval_invited') num? intervalInvited,
    @JsonKey(name: 'invited_traders') num? invitedTraders,
    @JsonKey(name: 'profit_sharing') num? profitSharing,
    @JsonKey(name: 'fixed_rebate_rate') num? fixedRebateRate,
    @JsonKey(name: 'total_profit') num? totalProfit,
    @JsonKey(name: 'total_fee') num? totalFee,
    @JsonKey(name: 'rebate_level') String? rebateLevel,
    @JsonKey(name: 'invite_url') String? inviteUrl,
    @JsonKey(name: 'invite_qr_code') String? inviteQrCode,
    @JsonKey(name: 'total_income') num? totalIncome,
    @JsonKey(name: 'withdrawable_amount') num? withdrawableAmount,
    @JsonKey(name: 'total_points') num? totalPoints,
    @JsonKey(name: 'point_balance') num? pointBalance,
    @JsonKey(name: 'today_points') num? todayPoints,
  }) = _RebateInfoItem;

  factory RebateInfoItem.fromJson(Map<String, Object?> json) =>
      _$RebateInfoItemFromJson(json);
}
