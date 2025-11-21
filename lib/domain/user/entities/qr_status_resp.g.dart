// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'qr_status_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QrStatusResp _$QrStatusRespFromJson(Map<String, dynamic> json) =>
    _QrStatusResp(
      status: (json['status'] as num?)?.toInt(),
      token: json['token'] == null
          ? null
          : QrTokenResp.fromJson(json['token'] as Map<String, dynamic>),
      device: json['device'] as String?,
      ip: json['ip'] as String?,
    );

Map<String, dynamic> _$QrStatusRespToJson(_QrStatusResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'token': instance.token,
      'device': instance.device,
      'ip': instance.ip,
    };

_QrTokenResp _$QrTokenRespFromJson(Map<String, dynamic> json) => _QrTokenResp(
      accessToken: json['access_token'] as String?,
      refreshToken: json['refresh_token'] as String?,
      expiresIn: (json['expires_in'] as num?)?.toInt(),
      tokenType: json['token_type'] as String?,
    );

Map<String, dynamic> _$QrTokenRespToJson(_QrTokenResp instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'refresh_token': instance.refreshToken,
      'expires_in': instance.expiresIn,
      'token_type': instance.tokenType,
    };
