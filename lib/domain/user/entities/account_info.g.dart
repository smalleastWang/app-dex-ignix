// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AccountInfo _$AccountInfoFromJson(Map<String, dynamic> json) => _AccountInfo(
      address: json['address'] as String?,
      agrState: json['agr_state'] as bool?,
      email: json['email'] as String?,
      referralCode: json['referral_code'] as String?,
      signUpType: json['sign_up_type'] as String?,
      registerType: json['register_type'] as String?,
      canSurvey: json['can_survey'] as bool?,
      nickname: json['nickname'] as String?,
      thirdParty: json['third_party'] == null
          ? null
          : ThirdParty.fromJson(json['third_party'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccountInfoToJson(_AccountInfo instance) =>
    <String, dynamic>{
      'address': instance.address,
      'agr_state': instance.agrState,
      'email': instance.email,
      'referral_code': instance.referralCode,
      'sign_up_type': instance.signUpType,
      'register_type': instance.registerType,
      'can_survey': instance.canSurvey,
      'nickname': instance.nickname,
      'third_party': instance.thirdParty,
    };

_ThirdParty _$ThirdPartyFromJson(Map<String, dynamic> json) => _ThirdParty(
      accountId: json['account_id'] as String?,
      userName: json['user_name'] as String?,
      referralCode: json['referral_code'] as String?,
      signUpType: json['sign_up_type'] as String?,
      canSurvey: json['can_survey'] as bool?,
    );

Map<String, dynamic> _$ThirdPartyToJson(_ThirdParty instance) =>
    <String, dynamic>{
      'account_id': instance.accountId,
      'user_name': instance.userName,
      'referral_code': instance.referralCode,
      'sign_up_type': instance.signUpType,
      'can_survey': instance.canSurvey,
    };
