import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/tpsl_type_utils.dart';
import 'package:ignix/domain/user/entities/open_order_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'open_order_detail_state.freezed.dart';

@freezed
abstract class OpenOrderDetailState with _$OpenOrderDetailState {
  const factory OpenOrderDetailState.initial() = Initial;

  const factory OpenOrderDetailState.loaded({
    required OpenOrderItem openOrderItem,
    required String collateralForUi,
    required String askPriceForUi,
    required String indexPrice,
    required UserEnterOpenOrderParams userEnterOpenOrderParams,
    required CalculatedOpenOrderParams calculatedOpenOrderParams,
    required bool? closeOpenOrderSuccess,
    required bool? updateTpSlSuccess,
    required String? errorMessage,
  }) = Loaded;

  const factory OpenOrderDetailState.loadedFailure({
    required String error,
    required String openOrderId,
  }) = LoadedFailure;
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
