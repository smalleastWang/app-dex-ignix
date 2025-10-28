// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_app_grant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginAppGrant _$LoginAppGrantFromJson(Map<String, dynamic> json) =>
    _LoginAppGrant(
      accountId: json['str_account_id'] as String?,
      token: json['token'] as String?,
      code: json['code'] as String?,
      type: $enumDecodeNullable(_$LoginAppGrantTypeEnumMap, json['type']),
    );

Map<String, dynamic> _$LoginAppGrantToJson(_LoginAppGrant instance) =>
    <String, dynamic>{
      'str_account_id': instance.accountId,
      'token': instance.token,
      'code': instance.code,
      'type': _$LoginAppGrantTypeEnumMap[instance.type],
    };

const _$LoginAppGrantTypeEnumMap = {
  LoginAppGrantType.allow: 'allow',
  LoginAppGrantType.deny: 'deny',
};
