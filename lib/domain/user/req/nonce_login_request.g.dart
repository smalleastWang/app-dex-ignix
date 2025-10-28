// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nonce_login_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NonceLoginRequest _$NonceLoginRequestFromJson(Map<String, dynamic> json) =>
    _NonceLoginRequest(
      address: json['address'] as String,
      signature: json['signature'] as String,
    );

Map<String, dynamic> _$NonceLoginRequestToJson(_NonceLoginRequest instance) =>
    <String, dynamic>{
      'address': instance.address,
      'signature': instance.signature,
    };
