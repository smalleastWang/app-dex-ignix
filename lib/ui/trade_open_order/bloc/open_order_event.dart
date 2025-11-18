import 'package:ignix/core/utils/tpsl_type_utils.dart';
import 'package:ignix/domain/pool/entities/pair_list_item.dart';
import 'package:ignix/domain/user/entities/open_order_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'open_order_event.freezed.dart';

@freezed
abstract class OpenOrderEvent with _$OpenOrderEvent {
  const factory OpenOrderEvent.initial() = Initial;

  const factory OpenOrderEvent.updateOpenOrders(List<OpenOrderItem> items) = UpdateOpenOrders;

  const factory OpenOrderEvent.updatePairPrice(List<PairListItem> pairs) = UpdatePairPrice;

  const factory OpenOrderEvent.cancel(String pairId, String orderId, int poolId) = Cancel;

  const factory OpenOrderEvent.updatePrice(String openOrderId, String price) = UpdatePrice;

  const factory OpenOrderEvent.updateTpSlType(String openOrderId, TpSlType tpSlType) = UpdateTpSlType;

  const factory OpenOrderEvent.updateTakeProfit(String openOrderId, String takeProfit) = UpdateTakeProfit;

  const factory OpenOrderEvent.updateStopLoss(String openOrderId, String stopLoss) = UpdateStopLoss;

  const factory OpenOrderEvent.clear(String openOrderId) = Clear;

  const factory OpenOrderEvent.submitTpSl(String openOrderId) = SubmitTpSl;

  const factory OpenOrderEvent.submitAdjustPrice(String openOrderId) = SubmitAdjustPrice;

  const factory OpenOrderEvent.closeOpenOrder(String openOrderId) = CloseOpenOrder;

  const factory OpenOrderEvent.resetTpsl(String openOrderId) = ResetTpsl;
}
