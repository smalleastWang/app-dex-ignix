import 'package:freezed_annotation/freezed_annotation.dart';

part 'set_referral_code_request.freezed.dart';
part 'set_referral_code_request.g.dart';

@freezed
abstract class SetReferralCodeRequest with _$SetReferralCodeRequest {
  @JsonSerializable(includeIfNull: false)
  const factory SetReferralCodeRequest({
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'referral_code') String? referralCode,
  }) = _SetReferralCodeRequest;

  factory SetReferralCodeRequest.fromJson(Map<String, Object?> json) =>
      _$SetReferralCodeRequestFromJson(json);
}
