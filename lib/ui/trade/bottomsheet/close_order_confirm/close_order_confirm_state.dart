import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/user/entities/position_item.dart';
import 'package:ignix/ui/common/bloc/toast/message.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'close_order_confirm_state.freezed.dart';

@freezed
abstract class CloseOrderConfirmState with _$CloseOrderConfirmState {
  const factory CloseOrderConfirmState.initial() = Initial;

  const factory CloseOrderConfirmState.loaded({
    required PositionItem position,
    required String indexPrice,
    required String pnl,
    required String roi,
    required String targetPositionSize,
    required String? limitPrice,
    required bool isHolding,
    @Default(false) bool isExecuting,
    @Default(false) bool isClosed,
    Message? message,
  }) = Loaded;
}

enum CloseOrderConfirmMessageType implements BaseMessageType {
  failureFetchPosition,
  failureSubmitCloseOrder,
  successSubmitCloseOrder;

  @override
  String getMessageFromType(BuildContext context, {List<dynamic>? extra}) {
    switch (this) {
      case CloseOrderConfirmMessageType.failureFetchPosition:
        if (extra?.firstOrNull is String) {
          return extra?.firstOrNull as String;
        } else {
          return context.text.trade_close_order_confirm_failure_fetch_position;
        }
      case CloseOrderConfirmMessageType.failureSubmitCloseOrder:
        if (extra?.firstOrNull is String) {
          return extra?.firstOrNull as String;
        } else {
          return context.text.trade_close_order_confirm_failure_submit_close_order;
        }
      case CloseOrderConfirmMessageType.successSubmitCloseOrder:
        return context.text.trade_close_order_confirm_success_submit_close_order;
    }
  }
}
