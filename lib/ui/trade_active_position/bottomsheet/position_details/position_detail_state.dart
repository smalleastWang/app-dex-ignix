import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/tpsl_type_utils.dart';
import 'package:iginx/domain/user/entities/position_item.dart';
import 'package:iginx/ui/common/bloc/toast/message.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'position_detail_state.freezed.dart';

@freezed
abstract class PositionDetailState with _$PositionDetailState {
  const factory PositionDetailState.initial() = Initial;

  const factory PositionDetailState.loaded({
    required UiNeedShowParams uiNeedShowParams,
    required UserEnterPositionParams userEnterPositionParams,
    required CalculatedPositionParams calculatedPositionParams,
    Message? message,
  }) = Loaded;

  const factory PositionDetailState.loadedFailure({
    required String error,
    required String positionId,
  }) = LoadedFailure;
}

@freezed
abstract class UiNeedShowParams with _$UiNeedShowParams {
  const factory UiNeedShowParams({
    required String indexPrice,
    required PositionItem positionItem,
    required String fundingFee,
    required String pnl,
    required String roi,
    required bool isHolding,
    required bool isShowOrderConfirm,
  }) = _UiNeedShowParams;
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

enum PositionDetailMessageType implements BaseMessageType {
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
  successSubmitClosePosition;

  @override
  String getMessageFromType(BuildContext context, {List<dynamic>? extra}) {
    switch (this) {
      case PositionDetailMessageType.failureFetchPosition:
        return context.text.trade_position_detail_no_found_position(extra?[0] ?? "");
      case PositionDetailMessageType.failureSubmitTpSl:
        if (extra != null && extra.isNotEmpty && extra.firstOrNull != null) {
          return extra.first;
        }
        return context.text.trade_position_detail_failure_submit_tpsl;
      case PositionDetailMessageType.successSubmitTpSl:
        return context.text.trade_position_detail_success_submit_tpsl;
      case PositionDetailMessageType.failureSubmitAddCollateral:
        if (extra != null && extra.isNotEmpty && extra.firstOrNull != null) {
          return extra.first;
        }
        return context.text.trade_position_detail_failure_submit_add_collateral;
      case PositionDetailMessageType.successSubmitAddCollateral:
        return context.text.trade_position_detail_success_submit_add_collateral;
      case PositionDetailMessageType.failureSubmitRemoveCollateral:
        if (extra != null && extra.isNotEmpty && extra.firstOrNull != null) {
          return extra.first;
        }
        return context.text.trade_position_detail_failure_submit_remove_collateral;
      case PositionDetailMessageType.successSubmitRemoveCollateral:
        return context.text.trade_position_detail_success_submit_remove_collateral;
      case PositionDetailMessageType.failureSubmitReversePosition:
        if (extra != null && extra.isNotEmpty && extra.firstOrNull != null) {
          return extra.first;
        }
        return context.text.trade_position_detail_failure_submit_reverse_position;
      case PositionDetailMessageType.successSubmitReversePosition:
        return context.text.trade_position_detail_success_submit_reverse_position;
      case PositionDetailMessageType.failureSubmitClosePosition:
        if (extra != null && extra.isNotEmpty && extra.firstOrNull != null) {
          return extra.first;
        }
        return context.text.trade_position_detail_failure_submit_close_position;
      case PositionDetailMessageType.successSubmitClosePosition:
        return context.text.trade_position_detail_success_submit_close_position;
    }
  }
}
