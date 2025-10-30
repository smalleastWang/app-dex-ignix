// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'simple_ticker.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SimpleTicker _$SimpleTickerFromJson(Map<String, dynamic> json) =>
    _SimpleTicker(
      c: json['c'] as String?,
      p1: json['p1'] as String?,
      pid: (json['pid'] as num?)?.toInt(),
      key: json['key'] as String?,
      ff: json['ff'] as String?,
      config: json['config'] == null
          ? null
          : Config.fromJson(json['config'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SimpleTickerToJson(_SimpleTicker instance) =>
    <String, dynamic>{
      'c': instance.c,
      'p1': instance.p1,
      'pid': instance.pid,
      'key': instance.key,
      'ff': instance.ff,
      'config': instance.config,
    };

_Config _$ConfigFromJson(Map<String, dynamic> json) => _Config(
      leverage: (json['leverage'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ConfigToJson(_Config instance) => <String, dynamic>{
      'leverage': instance.leverage,
    };
