import 'package:freezed_annotation/freezed_annotation.dart';

part 'trading_configs.freezed.dart';
part 'trading_configs.g.dart';

@freezed
abstract class TradingConfigs with _$TradingConfigs {
  const factory TradingConfigs({
    @JsonKey(name: 'max_add_margin') String? maxAddMargin,
    @JsonKey(name: 'min_remove_margin') String? minRemoveMargin,
    @JsonKey(name: 'liquidate_configs') LiquidateConfigs? liquidateConfigs,
    @JsonKey(name: 'is_shareprofit_active') bool? isShareProfitActive,
    @JsonKey(name: 'shareprofit_configs') ShareProfitConfigs? shareProfitConfigs,
  }) = _TradingConfigs;

  factory TradingConfigs.fromJson(Map<String, Object?> json) => _$TradingConfigsFromJson(json);
}

@freezed
abstract class ShareProfitConfigs with _$ShareProfitConfigs {
  const factory ShareProfitConfigs({
    @JsonKey(name: 'start_time') String? startTime,
    @JsonKey(name: 'end_time') String? endTime,
    @JsonKey(name: 'pair_configs') List<PairConfigs>? pairConfigs,
    @JsonKey(name: 'default_threshold') String? defaultThreshold,
  }) = _ShareProfitConfigs;

  factory ShareProfitConfigs.fromJson(Map<String, Object?> json) => _$ShareProfitConfigsFromJson(json);
}

@freezed
abstract class PairConfigs with _$PairConfigs {
  const factory PairConfigs({
    @JsonKey(name: 'pair_id') int? pairId,
    @JsonKey(name: 'threshold') String? threshold,
  }) = _PairConfigs;

  factory PairConfigs.fromJson(Map<String, Object?> json) => _$PairConfigsFromJson(json);
}

@freezed
abstract class LiquidateConfigs with _$LiquidateConfigs {
  const factory LiquidateConfigs({
    @JsonKey(name: 'isolated_configs') dynamic isolatedConfigs,
    @JsonKey(name: 'cross_configs') List<CrossConfigs>? crossConfigs,
  }) = _LiquidateConfigs;

  factory LiquidateConfigs.fromJson(Map<String, Object?> json) => _$LiquidateConfigsFromJson(json);
}

@freezed
abstract class CrossConfigs with _$CrossConfigs {
  const factory CrossConfigs({
    @JsonKey(name: 'imr') String? imr,
    @JsonKey(name: 'mmr') String? mmr,
    @JsonKey(name: 'min_size') String? minSize,
    @JsonKey(name: 'max_size') String? maxSize,
  }) = _CrossConfigs;

  factory CrossConfigs.fromJson(Map<String, Object?> json) => _$CrossConfigsFromJson(json);
}
