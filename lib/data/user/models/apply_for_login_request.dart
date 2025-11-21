import 'package:freezed_annotation/freezed_annotation.dart';

part 'apply_for_login_request.freezed.dart';
part 'apply_for_login_request.g.dart';

@freezed
abstract class ApplyForLoginRequest with _$ApplyForLoginRequest {
  const factory ApplyForLoginRequest({
    @JsonKey(name: 'device_info') required String deviceInfo,
    @JsonKey(name: 'code') required String code,
  }) = _ApplyForLoginRequest;

  factory ApplyForLoginRequest.fromJson(Map<String, Object?> json) => _$ApplyForLoginRequestFromJson(json);
}
