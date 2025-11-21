// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apply_for_login_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ApplyForLoginRequest _$ApplyForLoginRequestFromJson(
        Map<String, dynamic> json) =>
    _ApplyForLoginRequest(
      deviceInfo: json['device_info'] as String,
      code: json['code'] as String,
    );

Map<String, dynamic> _$ApplyForLoginRequestToJson(
        _ApplyForLoginRequest instance) =>
    <String, dynamic>{
      'device_info': instance.deviceInfo,
      'code': instance.code,
    };
