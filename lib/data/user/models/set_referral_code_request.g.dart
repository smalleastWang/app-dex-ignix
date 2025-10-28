// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_referral_code_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SetReferralCodeRequest _$SetReferralCodeRequestFromJson(
        Map<String, dynamic> json) =>
    _SetReferralCodeRequest(
      accountId: json['account_id'] as String?,
      referralCode: json['referral_code'] as String?,
    );

Map<String, dynamic> _$SetReferralCodeRequestToJson(
        _SetReferralCodeRequest instance) =>
    <String, dynamic>{
      if (instance.accountId case final value?) 'account_id': value,
      if (instance.referralCode case final value?) 'referral_code': value,
    };
