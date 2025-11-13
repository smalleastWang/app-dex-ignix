import 'package:iginx/core/extensions/context_ext.dart';
import 'package:flutter/material.dart';

enum OrderWay {
  openLong(1),
  closeShort(2),
  openShort(3),
  closeLong(4);

  final int type;

  const OrderWay(this.type);
}

class OrderWayUtils {
  OrderWayUtils._();

  static bool isLongByType(int? orderWay) {
    return orderWay == OrderWay.openLong.type || orderWay == OrderWay.closeLong.type;
  }

  static bool isLong(OrderWay orderWay) {
    return orderWay == OrderWay.openLong || orderWay == OrderWay.closeLong;
  }

  static bool isShortByType(int? orderWay) {
    return orderWay == OrderWay.closeShort.type || orderWay == OrderWay.openShort.type;
  }

  static bool isShort(OrderWay orderWay) {
    return orderWay == OrderWay.closeShort || orderWay == OrderWay.openShort;
  }

  static bool isClose(int? orderWay) {
    return orderWay == OrderWay.closeShort.type || orderWay == OrderWay.closeLong.type;
  }

  static OrderWay convert(int? orderWayType) {
    if (orderWayType == OrderWay.openLong.type) {
      return OrderWay.openLong;
    } else if (orderWayType == OrderWay.closeShort.type) {
      return OrderWay.closeShort;
    } else if (orderWayType == OrderWay.openShort.type) {
      return OrderWay.openShort;
    } else if (orderWayType == OrderWay.closeLong.type) {
      return OrderWay.closeLong;
    } else {
      throw Exception("Order Way not match, $orderWayType");
    }
  }

  static String getTextFromOrderWayType(BuildContext context, int? orderWay) {
    if (orderWay == OrderWay.openLong.type) {
      return context.text.open_long;
    } else if (orderWay == OrderWay.closeShort.type) {
      return context.text.close_short;
    } else if (orderWay == OrderWay.openShort.type) {
      return context.text.open_short;
    } else if (orderWay == OrderWay.closeLong.type) {
      return context.text.close_long;
    } else {
      return "";
    }
  }
}
