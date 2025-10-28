import 'package:freezed_annotation/freezed_annotation.dart';

part 'account_info.freezed.dart';
part 'account_info.g.dart';

@freezed
abstract class AccountInfo with _$AccountInfo {
  const factory AccountInfo({
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'agr_state') bool? agrState,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'referral_code') String? referralCode,
    @JsonKey(name: 'sign_up_type') String? signUpType,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'can_survey') bool? canSurvey,
  }) = _AccountInfo;

  factory AccountInfo.fromJson(Map<String, Object?> json) => _$AccountInfoFromJson(json);
}
