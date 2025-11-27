import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_info.freezed.dart';
part 'account_info.g.dart';

@freezed
abstract class AccountInfo with _$AccountInfo {
  const factory AccountInfo({
    // @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'agr_state') bool? agrState,
    @JsonKey(name: 'email') String? email,
    // @JsonKey(name: 'referral_code') String? referralCode,
    @JsonKey(name: 'sign_up_type') String? signUpType,
    @JsonKey(name: 'invite_code') String? inviteCode,
    // @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'register_type') String? registerType,
    @JsonKey(name: 'can_survey') bool? canSurvey,
    @JsonKey(name: 'nickname') String? nickname,
    @JsonKey(name: 'third_party') ThirdParty? thirdParty,
  }) = _AccountInfo;

  factory AccountInfo.fromJson(Map<String, Object?> json) => _$AccountInfoFromJson(json);
}



// @freezed
// abstract class AccountInfo with _$AccountInfo {
//   const factory AccountInfo({
//     @JsonKey(name: 'id') String? id,
//     @JsonKey(name: 'register_type') String? registerType,
//     @JsonKey(name: 'address') String? address,
//     @JsonKey(name: 'agr_state') bool? agrState,
//     @JsonKey(name: 'email') String? email,
//     @JsonKey(name: 'nickname') String? nickname,
//     @JsonKey(name: 'third_party') ThirdParty? thirdParty,
//   }) = _AccountInfo;

//   factory AccountInfo.fromJson(Map<String, Object?> json) => _$AccountInfoFromJson(json);
// }

@freezed
abstract class ThirdParty with _$ThirdParty {
  const factory ThirdParty({
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'referral_code') String? referralCode,
    @JsonKey(name: 'sign_up_type') String? signUpType,
    @JsonKey(name: 'can_survey') bool? canSurvey,
  }) = _ThirdParty;

  factory ThirdParty.fromJson(Map<String, Object?> json) => _$ThirdPartyFromJson(json);
}