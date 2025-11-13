import 'package:iginx/core/extensions/context_ext.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

enum OrderMode {
  normal(1), // 普通订单
  takeProfit(2), // 止盈订单
  stopLoss(3), // 止损订单
  liquidate(4), // 清算订单
  bankrupt(5), // 破产订单，标识用户破产
  adl(6), // 减仓订单
  downShift(7), // 降档订单
  self(8), // 强平对轧订单，自成交订单不用冻结资产，撮合结算时能保证两个订单对轧成交
  delisting(9), // 下架结算
  poolLiq(10); // 池子强平

  final int value;

  const OrderMode(this.value);
}

class OrderModeUtils {
  static OrderMode convert(int? value) {
    return OrderMode.values.firstWhereOrNull((element) => element.value == value) ?? OrderMode.normal;
  }

  static bool isLiquidate(OrderMode orderMode) {
    return orderMode == OrderMode.liquidate;
  }

  static String getTextForMode(BuildContext context, OrderMode orderMode) {
    if (isLiquidate(orderMode)) {
      return context.text.trade_order_mode_liquidation;
    }
    return "";
  }
}
