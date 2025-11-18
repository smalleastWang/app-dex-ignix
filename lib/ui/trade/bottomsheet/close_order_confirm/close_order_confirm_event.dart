import 'package:ignix/core/utils/order_type_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/domain/shared/entities/single_ticker.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'close_order_confirm_event.freezed.dart';

@freezed
abstract class CloseOrderConfirmEvent with _$CloseOrderConfirmEvent {
  const factory CloseOrderConfirmEvent.initialize(String positionId, String targetPositionSize, String? limitPrice) =
      Initialize;
  const factory CloseOrderConfirmEvent.updateTicker(SingleTicker singleTicker) = UpdateTicker;
  const factory CloseOrderConfirmEvent.submitCloseOrder(OrderWay? orderWay, OrderType? orderType) = SubmitCloseOrder;
  const factory CloseOrderConfirmEvent.positionClosed(String positionId) = PositionClosed;
  const factory CloseOrderConfirmEvent.saveDontShowCloseOrderConfirm() = SaveDontShowCloseOrderConfirm;
}
