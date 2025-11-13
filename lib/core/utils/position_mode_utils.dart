import 'package:iginx/core/extensions/context_ext.dart';
import 'package:flutter/material.dart';

enum PositionMode {
  oneWay(1),
  hedge(2),
  atomic(3);

  final int type;

  const PositionMode(this.type);
}

class PositionModeUtils {
  PositionModeUtils._();

  static PositionMode convert(int? positionMode) {
    if (PositionMode.hedge.type == positionMode) {
      return PositionMode.hedge;
    } else if (PositionMode.oneWay.type == positionMode) {
      return PositionMode.oneWay;
    } else if (PositionMode.atomic.type == positionMode) {
      return PositionMode.atomic;
    }

    throw Exception("No match type for position mode, $positionMode");
  }

  static bool isOneWay(PositionMode? positionMode) {
    return positionMode == PositionMode.oneWay;
  }

  static bool isHedge(PositionMode? positionMode) {
    return positionMode == PositionMode.hedge;
  }

  static bool isAtomic(PositionMode? positionMode) {
    return positionMode == PositionMode.atomic;
  }

  static String getTextForMode(BuildContext context, PositionMode? positionMode) {
    if (positionMode == PositionMode.oneWay) {
      return context.text.position_mode_one_way;
    } else if (positionMode == PositionMode.hedge) {
      return context.text.position_mode_hedge;
    } else if (positionMode == PositionMode.atomic) {
      return context.text.position_mode_atomic;
    }

    throw Exception("No match type for position mode, $positionMode");
  }
}
