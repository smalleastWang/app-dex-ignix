import 'package:ignix/core/extensions/context_ext.dart';
import 'package:flutter/material.dart';

enum PositionHistoryType {
  open(1),
  close(3),
  liquidation(4);

  final int type;

  const PositionHistoryType(this.type);
}

class PositionHistoryTypeUtils {
  PositionHistoryTypeUtils._();

  static bool isValid(int? positionHistoryType) {
    return positionHistoryType == PositionHistoryType.open.type ||
        positionHistoryType == PositionHistoryType.close.type ||
        positionHistoryType == PositionHistoryType.liquidation.type;
  }

  static PositionHistoryType convert(int? positionHistoryType) {
    if (positionHistoryType == PositionHistoryType.open.type) {
      return PositionHistoryType.open;
    } else if (positionHistoryType == PositionHistoryType.close.type) {
      return PositionHistoryType.close;
    } else if (positionHistoryType == PositionHistoryType.liquidation.type) {
      return PositionHistoryType.liquidation;
    }

    throw Exception("No match type for position history type, $positionHistoryType");
  }

  static String getTextForType(BuildContext context, PositionHistoryType? positionHistoryType) {
    if (positionHistoryType == PositionHistoryType.open) {
      return context.text.trade_position_history_type_open;
    } else if (positionHistoryType == PositionHistoryType.close) {
      return context.text.trade_position_history_type_close;
    } else if (positionHistoryType == PositionHistoryType.liquidation) {
      return context.text.trade_position_history_type_liquidation;
    }

    throw Exception("No match type for position history type, $positionHistoryType");
  }

  static bool isOpen(PositionHistoryType? positionHistoryType) {
    return positionHistoryType == PositionHistoryType.open;
  }

  static bool isClose(PositionHistoryType? positionHistoryType) {
    return positionHistoryType == PositionHistoryType.close;
  }

  static bool isLiquidation(PositionHistoryType? positionHistoryType) {
    return positionHistoryType == PositionHistoryType.liquidation;
  }
}
