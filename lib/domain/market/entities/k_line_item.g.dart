// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'k_line_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KLineItem _$KLineItemFromJson(Map<String, dynamic> json) => _KLineItem(
      close: json['c'] == null ? 0.0 : _stringToDouble(json['c']),
      granularity: json['g'] as String? ?? "",
      high: json['h'] == null ? 0.0 : _stringToDouble(json['h']),
      low: json['l'] == null ? 0.0 : _stringToDouble(json['l']),
      open: json['o'] == null ? 0.0 : _stringToDouble(json['o']),
      timestamp: (json['t'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$KLineItemToJson(_KLineItem instance) =>
    <String, dynamic>{
      'c': _doubleToString(instance.close),
      'g': instance.granularity,
      'h': _doubleToString(instance.high),
      'l': _doubleToString(instance.low),
      'o': _doubleToString(instance.open),
      't': instance.timestamp,
    };
