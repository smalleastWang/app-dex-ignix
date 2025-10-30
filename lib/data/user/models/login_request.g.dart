// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) =>
    _LoginRequest(
      pf: json['pf'] as String,
      method: json['method'] as String,
      accessToken: json['access_token'] as String,
      address: json['address'] as String,
      identityToken: json['identity_token'] as String,
      referralCode: json['referral_code'] as String?,
    );

Map<String, dynamic> _$LoginRequestToJson(_LoginRequest instance) =>
    <String, dynamic>{
      'pf': instance.pf,
      'method': instance.method,
      'access_token': instance.accessToken,
      'address': instance.address,
      'identity_token': instance.identityToken,
      'referral_code': instance.referralCode,
    };
