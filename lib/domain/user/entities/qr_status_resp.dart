import 'package:freezed_annotation/freezed_annotation.dart';

part 'qr_status_resp.freezed.dart';
part 'qr_status_resp.g.dart';


@freezed
abstract class QrStatusResp with _$QrStatusResp {
  const factory QrStatusResp({
    // 0-待扫码, 1-已扫码待确认, 2-已确认, 3-已拒绝，4-过期。status为0，web持续轮询；status为1，app持续轮询
    @JsonKey(name: 'status') int? status,
    @JsonKey(name: 'token') QrTokenResp? token,
    @JsonKey(name: 'device') String? device,
    @JsonKey(name: 'ip') String? ip,
  }) = _QrStatusResp;

  factory QrStatusResp.fromJson(Map<String, Object?> json) => _$QrStatusRespFromJson(json);
}

@freezed
abstract class QrTokenResp with _$QrTokenResp {
  const factory QrTokenResp({
    @JsonKey(name: 'access_token') String? accessToken,
    @JsonKey(name: 'refresh_token') String? refreshToken,
    @JsonKey(name: 'expires_in') int? expiresIn,
    @JsonKey(name: 'token_type') String? tokenType,
  }) = _QrTokenResp;

  factory QrTokenResp.fromJson(Map<String, Object?> json) => _$QrTokenRespFromJson(json);
}
