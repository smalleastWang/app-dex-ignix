import 'package:iginx/core/utils/tpsl_type_utils.dart';
import 'package:iginx/domain/shared/entities/single_ticker.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'open_order_detail_event.freezed.dart';

@freezed
abstract class OpenOrderDetailEvent with _$OpenOrderDetailEvent {
  const factory OpenOrderDetailEvent.initialize(String openOrderId) = Initialize;

  const factory OpenOrderDetailEvent.updateTicker(SingleTicker singleTicker) = UpdateTicker;

  const factory OpenOrderDetailEvent.updatePrice(String price) = UpdatePrice;

  const factory OpenOrderDetailEvent.updateTpSlType(TpSlType tpSlType) = UpdateTpSlType;

  const factory OpenOrderDetailEvent.updateTakeProfit(String takeProfit) = UpdateTakeProfit;

  const factory OpenOrderDetailEvent.updateStopLoss(String stopLoss) = UpdateStopLoss;

  const factory OpenOrderDetailEvent.clear() = Clear;

  const factory OpenOrderDetailEvent.submitTpSl() = SubmitTpSl;

  const factory OpenOrderDetailEvent.closeOpenOrder() = CloseOpenOrder;
}
