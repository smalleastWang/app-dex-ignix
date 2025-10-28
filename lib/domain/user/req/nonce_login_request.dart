import 'package:freezed_annotation/freezed_annotation.dart';

part 'nonce_login_request.freezed.dart';
part 'nonce_login_request.g.dart';

@freezed
abstract class NonceLoginRequest with _$NonceLoginRequest {
  const factory NonceLoginRequest({
    @JsonKey(name: 'address') required String address,
    @JsonKey(name: 'signature') required String signature,
  }) = _NonceLoginRequest;

  factory NonceLoginRequest.fromJson(Map<String, Object?> json) => _$NonceLoginRequestFromJson(json);

  @override
  Map<String, dynamic> toJson() => (this as _NonceLoginRequest).toJson();
}
