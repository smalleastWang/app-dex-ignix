import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/domain/user/entities/position_item.dart';
import 'package:iginx/ui/common/bloc/toast/message.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reverse_order_confirm_state.freezed.dart';

@freezed
abstract class ReverseOrderConfirmState with _$ReverseOrderConfirmState {
  const factory ReverseOrderConfirmState.initial() = Initial;

  const factory ReverseOrderConfirmState.loaded({
    required PositionItem position,
    required String indexPrice,
    required String pnl,
    required String roi,
    required String positionSize,
    required bool isHolding,
    @Default(false) bool isExecuting,
    @Default(false) bool isClosed,
    Message? message,
  }) = Loaded;
}

enum ReverseOrderConfirmMessageType implements BaseMessageType {
  failureFetchPosition,
  failureSubmitReverseOrder,
  successSubmitReverseOrder;

  @override
  String getMessageFromType(BuildContext context, {List<dynamic>? extra}) {
    switch (this) {
      case ReverseOrderConfirmMessageType.failureFetchPosition:
        if (extra?.firstOrNull is String) {
          return extra?.firstOrNull as String;
        } else {
          return context.text.trade_reverse_order_confirm_failure_fetch_position;
        }
      case ReverseOrderConfirmMessageType.failureSubmitReverseOrder:
        if (extra?.firstOrNull is String) {
          return extra?.firstOrNull as String;
        } else {
          return context.text.trade_reverse_order_confirm_failure_submit_reverse_order;
        }
      case ReverseOrderConfirmMessageType.successSubmitReverseOrder:
        return context.text.trade_reverse_order_confirm_success_submit_reverse_order;
    }
  }
}
