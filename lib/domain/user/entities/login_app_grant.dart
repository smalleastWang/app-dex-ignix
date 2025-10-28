import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_app_grant.freezed.dart';
part 'login_app_grant.g.dart';

enum LoginAppGrantType {
  allow("allow"),
  deny("deny");

  final String type;

  const LoginAppGrantType(this.type);
}

@freezed
abstract class LoginAppGrant with _$LoginAppGrant {
  const factory LoginAppGrant({
    @JsonKey(name: 'str_account_id') String? accountId,
    @JsonKey(name: 'token') String? token,
    @JsonKey(name: 'code') String? code,
    @JsonKey(name: 'type') LoginAppGrantType? type,
  }) = _LoginAppGrant;

  factory LoginAppGrant.fromJson(Map<String, Object?> json) => _$LoginAppGrantFromJson(json);
}
