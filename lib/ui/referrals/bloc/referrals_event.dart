import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'referrals_event.freezed.dart';

@freezed
abstract class ReferralsEvent with _$ReferralsEvent {
  const factory ReferralsEvent.initial() = ReferralsInitial;

  const factory ReferralsEvent.getInviteeList() = GetInviteeList;

  const factory ReferralsEvent.getRebateHistory() = GetRebateHistory;

  const factory ReferralsEvent.openReferralsManagementDashboardWeb() = OpenReferralsManagementDashboardWeb;

  const factory ReferralsEvent.initialReferralCode() = InitialReferralCode;

  const factory ReferralsEvent.validateReferralCode({
    required String referralCode,
    required String emptyReferralCodeMessage,
    required String invalidReferralCodeMessage,
  }) = ValidateReferralCode;

  const factory ReferralsEvent.setReferralCode({required String code, required BuildContext context}) = SetReferralCode;
}
