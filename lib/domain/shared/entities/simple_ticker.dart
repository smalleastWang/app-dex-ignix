import 'package:freezed_annotation/freezed_annotation.dart';

part 'simple_ticker.freezed.dart';
part 'simple_ticker.g.dart';

@freezed
abstract class SimpleTicker with _$SimpleTicker {
  const factory SimpleTicker({
    @JsonKey(name: 'c') String? c,
    @JsonKey(name: 'p1') String? p1,
    @JsonKey(name: 'pid') int? pid,
    @JsonKey(name: 'key') String? key,
    @JsonKey(name: 'ff') String? ff,
    @JsonKey(name: 'config') Config? config,
  }) = _SimpleTicker;

  factory SimpleTicker.fromJson(Map<String, Object?> json) => _$SimpleTickerFromJson(json);
}

@freezed
abstract class Config with _$Config {
  const factory Config({
    @JsonKey(name: 'leverage') int? leverage,
  }) = _Config;

  factory Config.fromJson(Map<String, Object?> json) => _$ConfigFromJson(json);
}
