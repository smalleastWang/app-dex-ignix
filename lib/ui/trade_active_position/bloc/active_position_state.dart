import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/tpsl_type_utils.dart';
import 'package:iginx/domain/user/entities/position_item.dart';
import 'package:iginx/ui/common/bloc/toast/message.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'active_position_state.freezed.dart';

@freezed
abstract class ActivePositionState with _$ActivePositionState {
  const factory ActivePositionState({
    @Default([]) List<PositionItemWrap> positions,
    @Default(false) bool isShowCloseOrderConfirm,
    Message? message,
  }) = _ActivePositionState;
}

@freezed
abstract class PositionItemWrap with _$PositionItemWrap {
  const factory PositionItemWrap({
    required PositionItem position,
    required String roi,
    required String pnl,
    required String indexPrice,
    required String im,
    required String decimal,
    required String? positionMmr,
    required UserEnterPositionParams userEnterPositionParams,
    required CalculatedPositionParams calculatedPositionParams,
    required bool isExecuting,
  }) = _PositionItemWrap;
}

@freezed
abstract class UserEnterPositionParams with _$UserEnterPositionParams {
  const factory UserEnterPositionParams({
    required int leverage,
    required TpSlType tpslType,
    required String takeProfit,
    required String stopLoss,
    required String addCollateral,
    required String removeCollateral,
    required String targetPositionSize,
  }) = _UserEnterPositionParams;
}

@freezed
abstract class CalculatedPositionParams with _$CalculatedPositionParams {
  const CalculatedPositionParams._();

  const factory CalculatedPositionParams({
    required String? tpPnl,
    required String? slPnl,
    required String? tpPrice,
    required String? slPrice,
    required String? newCollateral,
    required String? newLeverage,
  }) = _CalculatedPositionParams;

  bool isAllClear() {
    return tpPnl.isNullOrEmpty() && slPnl.isNullOrEmpty() && tpPrice.isNullOrEmpty() && slPrice.isNullOrEmpty();
  }
}

enum ActivePositionMessageType implements BaseMessageType {
  failureSubmitCloseOrder,
  successSubmitCloseOrder,
  failureSubmitReverseOrder,
  successSubmitReverseOrder,
  failureFetchPosition,
  failureSubmitTpSl,
  successSubmitTpSl,
  failureSubmitAddCollateral,
  successSubmitAddCollateral,
  failureSubmitRemoveCollateral,
  successSubmitRemoveCollateral,
  failureSubmitReversePosition,
  successSubmitReversePosition,
  failureSubmitClosePosition,
  successSubmitClosePosition,
  failureExistsOrderTpslLimit;

  @override
  String getMessageFromType(BuildContext context, {List<dynamic>? extra}) {
    switch (this) {
      case ActivePositionMessageType.failureSubmitCloseOrder:
        if (extra != null && extra.isNotEmpty && extra.firstOrNull != null) {
          return extra.first;
        }

        return context.text.trade_active_position_failure_submit_close_order;
      case ActivePositionMessageType.successSubmitCloseOrder:
        return context.text.trade_active_position_success_submit_close_order;
      case ActivePositionMessageType.failureSubmitReverseOrder:
        if (extra != null && extra.isNotEmpty && extra.firstOrNull != null) {
          return extra.first;
        }
        return context.text.trade_active_position_failure_submit_reverse_order;
      case ActivePositionMessageType.successSubmitReverseOrder:
        return context.text.trade_active_position_success_submit_reverse_order;
      case ActivePositionMessageType.failureFetchPosition:
        return context.text.trade_position_detail_no_found_position(extra?[0] ?? "");
      case ActivePositionMessageType.failureSubmitTpSl:
        if (extra != null && extra.isNotEmpty && extra.firstOrNull != null) {
          return extra.first;
        }
        return context.text.trade_position_detail_failure_submit_tpsl;
      case ActivePositionMessageType.successSubmitTpSl:
        return context.text.trade_position_detail_success_submit_tpsl;
      case ActivePositionMessageType.failureSubmitAddCollateral:
        if (extra != null && extra.isNotEmpty && extra.firstOrNull != null) {
          return extra.first;
        }
        return context.text.trade_position_detail_failure_submit_add_collateral;
      case ActivePositionMessageType.successSubmitAddCollateral:
        return context.text.trade_position_detail_success_submit_add_collateral;
      case ActivePositionMessageType.failureSubmitRemoveCollateral:
        if (extra != null && extra.isNotEmpty && extra.firstOrNull != null) {
          return extra.first;
        }
        return context.text.trade_position_detail_failure_submit_remove_collateral;
      case ActivePositionMessageType.successSubmitRemoveCollateral:
        return context.text.trade_position_detail_success_submit_remove_collateral;
      case ActivePositionMessageType.failureSubmitReversePosition:
        if (extra != null && extra.isNotEmpty && extra.firstOrNull != null) {
          return extra.first;
        }
        return context.text.trade_position_detail_failure_submit_reverse_position;
      case ActivePositionMessageType.successSubmitReversePosition:
        return context.text.trade_position_detail_success_submit_reverse_position;
      case ActivePositionMessageType.failureSubmitClosePosition:
        if (extra != null && extra.isNotEmpty && extra.firstOrNull != null) {
          return extra.first;
        }
        return context.text.trade_position_detail_failure_submit_close_position;
      case ActivePositionMessageType.successSubmitClosePosition:
        return context.text.trade_position_detail_success_submit_close_position;

      case ActivePositionMessageType.failureExistsOrderTpslLimit:
        return extra?[0] as String;
    }
  }
}
