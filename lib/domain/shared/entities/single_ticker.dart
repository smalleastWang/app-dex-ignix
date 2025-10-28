import 'package:freezed_annotation/freezed_annotation.dart';

part 'single_ticker.freezed.dart';
part 'single_ticker.g.dart';

@freezed
abstract class SingleTicker with _$SingleTicker {
  const factory SingleTicker({
    @JsonKey(name: 'h') String? h,
    @JsonKey(name: 'l') String? l,
    @JsonKey(name: 'o') String? o,
    @JsonKey(name: 'c') String? c,
    @JsonKey(name: 'p1') String? p1,
    @JsonKey(name: 'ffFee') String? ffFee,
    @JsonKey(name: 't') int? t,
    @JsonKey(name: 'pid') int? pid,
    @JsonKey(name: 'v24') String? v24,
    @JsonKey(name: 'ol') String? ol,
    @JsonKey(name: 'sl') String? sl,
    @JsonKey(name: 'tr') String? tr,
    @JsonKey(name: 'ff') String? ff,
    @JsonKey(name: 'o_limit') String? oLimit,
    @JsonKey(name: 'ms') String? ms,

    // defined in app local, not server response field
    @JsonKey(name: 'pairId') String? pairId,
  }) = _SingleTicker;

  factory SingleTicker.fromJson(Map<String, Object?> json) => _$SingleTickerFromJson(json);
}
