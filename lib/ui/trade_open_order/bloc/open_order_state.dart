import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/tpsl_type_utils.dart';
import 'package:ignix/domain/user/entities/open_order_item.dart';
import 'package:ignix/ui/common/bloc/toast/message.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'open_order_state.freezed.dart';

@freezed
abstract class OpenOrderState with _$OpenOrderState {
  const factory OpenOrderState({
    @Default([]) List<OpenOrderItemWrap> items,
    @Default(false) bool isExecuting,
    Message? message,
  }) = _OpenOrderState;
}

@freezed
abstract class OpenOrderItemWrap with _$OpenOrderItemWrap {
  const factory OpenOrderItemWrap({
    required String indexPrice,
    required OpenOrderItem openOrderItem,
    required String collateralForUi,
    required String askPriceForUi,
    required UserEnterOpenOrderParams userEnterOpenOrderParams,
    required CalculatedOpenOrderParams calculatedOpenOrderParams,
    required bool? closeOpenOrderSuccess,
    required bool? updateTpSlSuccess,
    required bool? updateAdjustPriceSuccess,
  }) = _OpenOrderItemWrap;
}

@freezed
abstract class UserEnterOpenOrderParams with _$UserEnterOpenOrderParams {
  const factory UserEnterOpenOrderParams({
    required String price,
    required TpSlType tpslType,
    required String takeProfit,
    required String stopLoss,
  }) = _UserEnterOpenOrderParams;
}

@freezed
abstract class CalculatedOpenOrderParams with _$CalculatedOpenOrderParams {
  const CalculatedOpenOrderParams._();

  const factory CalculatedOpenOrderParams({
    required String? tpPnl,
    required String? slPnl,
    required String? tpPrice,
    required String? slPrice,
  }) = _CalculatedOpenOrderParams;

  bool isAllClear() {
    return tpPnl.isNullOrEmpty() && slPnl.isNullOrEmpty() && tpPrice.isNullOrEmpty() && slPrice.isNullOrEmpty();
  }
}

enum OpenOrderMessageType implements BaseMessageType {
  failureCancelOrder,
  successCancelOrder,
  failureUpdateTpSl,
  successUpdateTpSl,
  failureUpdateAdjustPrice,
  successUpdateAdjustPrice,
  failureExistsOrderTpslLimit;

  @override
  String getMessageFromType(BuildContext context, {List<dynamic>? extra}) {
    switch (this) {
      case OpenOrderMessageType.failureCancelOrder:
        return extra?.firstOrNull as String? ?? context.text.trade_open_order_failure_cancel_order;
      case OpenOrderMessageType.successCancelOrder:
        return context.text.trade_open_order_success_cancel_order;
      case OpenOrderMessageType.failureUpdateTpSl:
        return extra?.firstOrNull as String? ?? context.text.trade_open_order_failure_update_tp_sl;
      case OpenOrderMessageType.successUpdateTpSl:
        return context.text.trade_open_order_success_update_tp_sl;
      case OpenOrderMessageType.failureUpdateAdjustPrice:
        return extra?.firstOrNull as String? ?? context.text.trade_open_order_failure_update_adjust_price;
      case OpenOrderMessageType.successUpdateAdjustPrice:
        return context.text.trade_open_order_success_update_adjust_price;

      case OpenOrderMessageType.failureExistsOrderTpslLimit:
        return extra?[0] as String;
    }
  }
}
