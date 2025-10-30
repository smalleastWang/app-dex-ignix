// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_daily_status_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PublicDailyStatus _$PublicDailyStatusFromJson(Map<String, dynamic> json) =>
    _PublicDailyStatus(
      totalSize: json['total_size'] as String?,
      totalTrader: (json['total_trader'] as num?)?.toInt(),
      totalPnl: json['total_pnl'] as String?,
      dailyStats: (json['daily_stats'] as List<dynamic>?)
          ?.map((e) => DailyStats.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PublicDailyStatusToJson(_PublicDailyStatus instance) =>
    <String, dynamic>{
      'total_size': instance.totalSize,
      'total_trader': instance.totalTrader,
      'total_pnl': instance.totalPnl,
      'daily_stats': instance.dailyStats,
    };

_DailyStats _$DailyStatsFromJson(Map<String, dynamic> json) => _DailyStats(
      date: json['date'] as String?,
      dailySize: json['daily_size'] as String?,
      dailyTrader: (json['daily_trader'] as num?)?.toInt(),
      dailyPnl: json['daily_pnl'] as String?,
      dailyCollateral: json['daily_collateral'] as String?,
    );

Map<String, dynamic> _$DailyStatsToJson(_DailyStats instance) =>
    <String, dynamic>{
      'date': instance.date,
      'daily_size': instance.dailySize,
      'daily_trader': instance.dailyTrader,
      'daily_pnl': instance.dailyPnl,
      'daily_collateral': instance.dailyCollateral,
    };
