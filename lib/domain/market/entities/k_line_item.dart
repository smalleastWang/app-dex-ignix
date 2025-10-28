import 'package:freezed_annotation/freezed_annotation.dart';

part 'k_line_item.freezed.dart';
part 'k_line_item.g.dart';

@freezed
abstract class KLineItem with _$KLineItem {
  const factory KLineItem({
    @JsonKey(name: 'c', fromJson: _stringToDouble, toJson: _doubleToString) @Default(0.0) double close,
    @JsonKey(name: 'g') @Default("") String granularity,
    @JsonKey(name: 'h', fromJson: _stringToDouble, toJson: _doubleToString) @Default(0.0) double high,
    @JsonKey(name: 'l', fromJson: _stringToDouble, toJson: _doubleToString) @Default(0.0) double low,
    @JsonKey(name: 'o', fromJson: _stringToDouble, toJson: _doubleToString) @Default(0.0) double open,
    @JsonKey(name: 't') @Default(0) int timestamp,
  }) = _KLineItem;

  factory KLineItem.fromJson(Map<String, Object?> json) => _$KLineItemFromJson(json);
}

double _stringToDouble(dynamic value) {
  if (value == null) return 0.0;
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value) ?? 0.0;
  return 0.0;
}

String _doubleToString(double value) => value.toString();
