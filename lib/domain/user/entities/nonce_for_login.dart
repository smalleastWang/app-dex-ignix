import 'package:freezed_annotation/freezed_annotation.dart';

part 'nonce_for_login.freezed.dart';
part 'nonce_for_login.g.dart';

@freezed
abstract class NonceForLogin with _$NonceForLogin {
  const factory NonceForLogin({
    @JsonKey(name: 'nonce') String? nonce,
  }) = _NonceForLogin;

  factory NonceForLogin.fromJson(Map<String, Object?> json) => _$NonceForLoginFromJson(json);
}
