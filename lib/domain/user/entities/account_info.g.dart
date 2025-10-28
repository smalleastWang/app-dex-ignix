// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AccountInfo _$AccountInfoFromJson(Map<String, dynamic> json) => _AccountInfo(
      accountId: json['account_id'] as String?,
      address: json['address'] as String?,
      agrState: json['agr_state'] as bool?,
      email: json['email'] as String?,
      referralCode: json['referral_code'] as String?,
      signUpType: json['sign_up_type'] as String?,
      userName: json['user_name'] as String?,
      canSurvey: json['can_survey'] as bool?,
    );

Map<String, dynamic> _$AccountInfoToJson(_AccountInfo instance) =>
    <String, dynamic>{
      'account_id': instance.accountId,
      'address': instance.address,
      'agr_state': instance.agrState,
      'email': instance.email,
      'referral_code': instance.referralCode,
      'sign_up_type': instance.signUpType,
      'user_name': instance.userName,
      'can_survey': instance.canSurvey,
    };
