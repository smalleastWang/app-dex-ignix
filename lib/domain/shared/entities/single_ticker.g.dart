// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'single_ticker.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SingleTicker _$SingleTickerFromJson(Map<String, dynamic> json) =>
    _SingleTicker(
      h: json['h'] as String?,
      l: json['l'] as String?,
      o: json['o'] as String?,
      c: json['c'] as String?,
      p1: json['p1'] as String?,
      ffFee: json['ffFee'] as String?,
      t: (json['t'] as num?)?.toInt(),
      pid: (json['pid'] as num?)?.toInt(),
      v24: json['v24'] as String?,
      ol: json['ol'] as String?,
      sl: json['sl'] as String?,
      tr: json['tr'] as String?,
      ff: json['ff'] as String?,
      oLimit: json['o_limit'] as String?,
      ms: json['ms'] as String?,
      pairId: json['pairId'] as String?,
    );

Map<String, dynamic> _$SingleTickerToJson(_SingleTicker instance) =>
    <String, dynamic>{
      'h': instance.h,
      'l': instance.l,
      'o': instance.o,
      'c': instance.c,
      'p1': instance.p1,
      'ffFee': instance.ffFee,
      't': instance.t,
      'pid': instance.pid,
      'v24': instance.v24,
      'ol': instance.ol,
      'sl': instance.sl,
      'tr': instance.tr,
      'ff': instance.ff,
      'o_limit': instance.oLimit,
      'ms': instance.ms,
      'pairId': instance.pairId,
    };
