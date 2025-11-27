import 'package:ignix/domain/user/entities/invitee_list_item.dart';
import 'package:ignix/domain/user/entities/invitee_list_item_v3.dart';
import 'package:ignix/domain/user/entities/rebate_info_item.dart';
import 'package:ignix/domain/user/entities/rebate_list_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ignix/domain/user/entities/rebate_list_item_v3.dart';

part 'referrals_state.freezed.dart';

@freezed
abstract class ReferralsState with _$ReferralsState {
  const factory ReferralsState({
    @Default(RebateInfoItem()) RebateInfoItem rebateInfo,
    @Default([]) List<RebateListItemV3> rebateList,
    @Default([]) List<InviteeListItemV3> inviteeList,
    @Default(true) bool hasLoadingRebate,
    @Default(true) bool hasLoadingInvitee,
    @Default(false) bool hasLoadingSetReferralCode,
    @Default(false) bool isFormValid,
    String? invalidetReferralCodeMessage,
  }) = _ReferralsState;
}
