import 'package:ignix/domain/user/entities/invitee_list_item.dart';
import 'package:ignix/domain/user/entities/rebate_info_item.dart';
import 'package:ignix/domain/user/entities/rebate_list_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'referrals_state.freezed.dart';

@freezed
abstract class ReferralsState with _$ReferralsState {
  const factory ReferralsState({
    @Default(RebateInfoItem()) RebateInfoItem rebateInfo,
    @Default([]) List<RebateListItem> rebateList,
    @Default([]) List<InviteeListItem> inviteeList,
    @Default(true) bool hasLoadingRebate,
    @Default(true) bool hasLoadingInvitee,
    @Default(false) bool hasLoadingSetReferralCode,
    @Default(false) bool isFormValid,
    String? invalidetReferralCodeMessage,
  }) = _ReferralsState;
}
