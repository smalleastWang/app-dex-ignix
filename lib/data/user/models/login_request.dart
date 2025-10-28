import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_request.freezed.dart';
part 'login_request.g.dart';

@freezed
abstract class LoginRequest with _$LoginRequest {
  const factory LoginRequest({
    @JsonKey(name: 'pf') required String pf,
    @JsonKey(name: 'method') required String method,
    @JsonKey(name: 'access_token') required String accessToken,
    @JsonKey(name: 'address') required String address,
    @JsonKey(name: 'identity_token') required String identityToken,
    @JsonKey(name: 'referral_code') String? referralCode,
  }) = _LoginRequest;

  factory LoginRequest.fromJson(Map<String, Object?> json) => _$LoginRequestFromJson(json);
}
