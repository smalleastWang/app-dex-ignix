import 'package:ignix/core/extensions/context_ext.dart';
import 'package:flutter/material.dart';

enum OrderType {
  market("market"),
  limit("limit"),
  stopLimit("stop_limit"),
  stopMarket("stop_market"),
  trailingStop("trailing_stop");

  final String type;

  const OrderType(this.type);
}

class OrderTypeUtils {
  OrderTypeUtils._();

  static bool isMarket(OrderType? orderType) {
    return orderType == OrderType.market;
  }

  static bool isLimit(OrderType? orderType) {
    return orderType == OrderType.limit;
  }

  static bool isStopLimit(OrderType? orderType) {
    return orderType == OrderType.stopLimit;
  }

  static bool isStopMarket(OrderType? orderType) {
    return orderType == OrderType.stopMarket;
  }

  static bool isTrailingStop(OrderType? orderType) {
    return orderType == OrderType.trailingStop;
  }

  static OrderType? convert(String? orderType) {
    if (orderType == OrderType.limit.type) {
      return OrderType.limit;
    } else if (orderType == OrderType.market.type) {
      return OrderType.market;
    } else if (orderType == OrderType.stopLimit.type) {
      return OrderType.stopLimit;
    } else if (orderType == OrderType.stopMarket.type) {
      return OrderType.stopMarket;
    } else if (orderType == OrderType.trailingStop.type) {
      return OrderType.trailingStop;
    }
    throw Exception("No match orderType, $orderType");
  }

  static String getTextForTypeWithOrder(BuildContext context, OrderType? orderType) {
    if (orderType == OrderType.market) {
      return context.text.order_type_market_order;
    } else if (orderType == OrderType.limit) {
      return context.text.order_type_limit_order;
    } else if (orderType == OrderType.stopLimit) {
      return context.text.order_type_stop_limit_order;
    } else if (orderType == OrderType.stopMarket) {
      return context.text.order_type_stop_market_order;
    } else if (orderType == OrderType.trailingStop) {
      return context.text.order_type_trailing_stop_order;
    }

    throw Exception("No match orderType, $orderType");
  }

  static String getTextForType(BuildContext context, OrderType? orderType) {
    if (orderType == OrderType.market) {
      return context.text.order_type_market;
    } else if (orderType == OrderType.limit) {
      return context.text.order_type_limit;
    } else if (orderType == OrderType.stopLimit) {
      return context.text.order_type_stop_limit;
    } else if (orderType == OrderType.stopMarket) {
      return context.text.order_type_stop_market;
    } else if (orderType == OrderType.trailingStop) {
      return context.text.order_type_trailing_stop;
    }

    throw Exception("No match orderType, $orderType");
  }
}
