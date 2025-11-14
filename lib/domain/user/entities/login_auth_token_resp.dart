import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_auth_token_resp.freezed.dart';
part 'login_auth_token_resp.g.dart';

@freezed
abstract class LoginAuthTokenResp with _$LoginAuthTokenResp {
  const factory LoginAuthTokenResp({
    @JsonKey(name: 'access_token') String? accessToken,
    @JsonKey(name: 'expires_in') int? expiresIn,
    @JsonKey(name: 'token_type') String? tokenType,
  }) = _LoginAuthTokenResp;

  factory LoginAuthTokenResp.fromJson(Map<String, Object?> json) => _$LoginAuthTokenRespFromJson(json);
}
