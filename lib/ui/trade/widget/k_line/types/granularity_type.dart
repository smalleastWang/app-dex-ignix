import 'package:iginx/core/extensions/context_ext.dart';
import 'package:flutter/material.dart';

/// 时间粒度枚举
enum GranularityType {
  oneSecond('1s', isShowOutSideTime: true),
  oneMinute('1m', isShowOutSideTime: true),
  fiveMinutes('5m', isShowOutSideTime: true),
  fifteenMinutes('15m', isShowOutSideTime: true),
  thirtyMinutes('30m'),
  oneHour('1h', isShowOutSideTime: true),
  twoHours('2h'),
  fourHours('4h'),
  sixHours('6h'),
  twelveHours('12h'),
  oneDay('1d');

  const GranularityType(this.value, {this.isShowOutSideTime = false});

  final String value;
  final bool isShowOutSideTime;

  String getDisplayName(BuildContext context) {
    switch (this) {
      case GranularityType.oneSecond:
        return context.text.trade_kline_interval_1s;
      case GranularityType.oneMinute:
        return context.text.trade_kline_interval_1m;
      case GranularityType.fiveMinutes:
        return context.text.trade_kline_interval_5m;
      case GranularityType.fifteenMinutes:
        return context.text.trade_kline_interval_15m;
      case GranularityType.thirtyMinutes:
        return context.text.trade_kline_interval_30m;
      case GranularityType.oneHour:
        return context.text.trade_kline_interval_1h;
      case GranularityType.twoHours:
        return context.text.trade_kline_interval_2h;
      case GranularityType.sixHours:
        return context.text.trade_kline_interval_6h;
      case GranularityType.twelveHours:
        return context.text.trade_kline_interval_12h;
      case GranularityType.fourHours:
        return context.text.trade_kline_interval_4h;
      case GranularityType.oneDay:
        return context.text.trade_kline_interval_1d;
    }
  }
}
