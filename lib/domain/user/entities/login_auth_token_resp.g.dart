// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_auth_token_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginAuthTokenResp _$LoginAuthTokenRespFromJson(Map<String, dynamic> json) =>
    _LoginAuthTokenResp(
      accessToken: json['access_token'] as String?,
      expiresIn: (json['expires_in'] as num?)?.toInt(),
      tokenType: json['token_type'] as String?,
    );

Map<String, dynamic> _$LoginAuthTokenRespToJson(_LoginAuthTokenResp instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'expires_in': instance.expiresIn,
      'token_type': instance.tokenType,
    };
