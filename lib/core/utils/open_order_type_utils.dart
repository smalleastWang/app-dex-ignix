import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/dynamic_ext.dart';
import 'package:flutter/material.dart';
import 'package:talker/talker.dart';

enum OpenOrderType {
  positionSize(1),
  collateral(2);

  final int type;

  const OpenOrderType(this.type);
}

class OpenOrderTypeUtils {
  OpenOrderTypeUtils._();

  static bool isPositionSize(OpenOrderType? openOrderType) {
    return openOrderType == OpenOrderType.positionSize;
  }

  static bool isCollateral(OpenOrderType? openOrderType) {
    return openOrderType == OpenOrderType.collateral;
  }

  static String getTextForType(BuildContext context, OpenOrderType? openOrderType) {
    if (isPositionSize(openOrderType)) {
      return context.text.trade_open_order_type_position_size;
    } else if (isCollateral(openOrderType)) {
      return context.text.trade_open_order_type_collateral;
    }

    "No match open order type, $openOrderType".log(level: LogLevel.error);
    return "";
  }

  static String getSimpleTextForType(BuildContext context, OpenOrderType? openOrderType) {
    if (isPositionSize(openOrderType)) {
      return context.text.trade_open_order_type_position_size_simple;
    } else if (isCollateral(openOrderType)) {
      return context.text.trade_open_order_type_collateral_simple;
    }

    "No match open order type, $openOrderType".log(level: LogLevel.error);
    return "";
  }
}
