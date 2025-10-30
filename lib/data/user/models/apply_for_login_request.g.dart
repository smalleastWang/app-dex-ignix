// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'apply_for_login_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ApplyForLoginRequest _$ApplyForLoginRequestFromJson(
        Map<String, dynamic> json) =>
    _ApplyForLoginRequest(
      type: json['type'] as String,
      code: json['code'] as String,
    );

Map<String, dynamic> _$ApplyForLoginRequestToJson(
        _ApplyForLoginRequest instance) =>
    <String, dynamic>{
      'type': instance.type,
      'code': instance.code,
    };
