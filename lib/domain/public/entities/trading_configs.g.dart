// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trading_configs.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TradingConfigs _$TradingConfigsFromJson(Map<String, dynamic> json) =>
    _TradingConfigs(
      maxAddMargin: json['max_add_margin'] as String?,
      minRemoveMargin: json['min_remove_margin'] as String?,
      liquidateConfigs: json['liquidate_configs'] == null
          ? null
          : LiquidateConfigs.fromJson(
              json['liquidate_configs'] as Map<String, dynamic>),
      isShareProfitActive: json['is_shareprofit_active'] as bool?,
      shareProfitConfigs: json['shareprofit_configs'] == null
          ? null
          : ShareProfitConfigs.fromJson(
              json['shareprofit_configs'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TradingConfigsToJson(_TradingConfigs instance) =>
    <String, dynamic>{
      'max_add_margin': instance.maxAddMargin,
      'min_remove_margin': instance.minRemoveMargin,
      'liquidate_configs': instance.liquidateConfigs,
      'is_shareprofit_active': instance.isShareProfitActive,
      'shareprofit_configs': instance.shareProfitConfigs,
    };

_ShareProfitConfigs _$ShareProfitConfigsFromJson(Map<String, dynamic> json) =>
    _ShareProfitConfigs(
      startTime: json['start_time'] as String?,
      endTime: json['end_time'] as String?,
      pairConfigs: (json['pair_configs'] as List<dynamic>?)
          ?.map((e) => PairConfigs.fromJson(e as Map<String, dynamic>))
          .toList(),
      defaultThreshold: json['default_threshold'] as String?,
    );

Map<String, dynamic> _$ShareProfitConfigsToJson(_ShareProfitConfigs instance) =>
    <String, dynamic>{
      'start_time': instance.startTime,
      'end_time': instance.endTime,
      'pair_configs': instance.pairConfigs,
      'default_threshold': instance.defaultThreshold,
    };

_PairConfigs _$PairConfigsFromJson(Map<String, dynamic> json) => _PairConfigs(
      pairId: (json['pair_id'] as num?)?.toInt(),
      threshold: json['threshold'] as String?,
    );

Map<String, dynamic> _$PairConfigsToJson(_PairConfigs instance) =>
    <String, dynamic>{
      'pair_id': instance.pairId,
      'threshold': instance.threshold,
    };

_LiquidateConfigs _$LiquidateConfigsFromJson(Map<String, dynamic> json) =>
    _LiquidateConfigs(
      isolatedConfigs: json['isolated_configs'],
      crossConfigs: (json['cross_configs'] as List<dynamic>?)
          ?.map((e) => CrossConfigs.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$LiquidateConfigsToJson(_LiquidateConfigs instance) =>
    <String, dynamic>{
      'isolated_configs': instance.isolatedConfigs,
      'cross_configs': instance.crossConfigs,
    };

_CrossConfigs _$CrossConfigsFromJson(Map<String, dynamic> json) =>
    _CrossConfigs(
      imr: json['imr'] as String?,
      mmr: json['mmr'] as String?,
      minSize: json['min_size'] as String?,
      maxSize: json['max_size'] as String?,
    );

Map<String, dynamic> _$CrossConfigsToJson(_CrossConfigs instance) =>
    <String, dynamic>{
      'imr': instance.imr,
      'mmr': instance.mmr,
      'min_size': instance.minSize,
      'max_size': instance.maxSize,
    };
