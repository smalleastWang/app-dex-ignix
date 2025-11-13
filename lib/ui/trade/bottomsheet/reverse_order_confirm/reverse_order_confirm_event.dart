import 'package:iginx/domain/shared/entities/single_ticker.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reverse_order_confirm_event.freezed.dart';

@freezed
abstract class ReverseOrderConfirmEvent with _$ReverseOrderConfirmEvent {
  const factory ReverseOrderConfirmEvent.initialize(String positionId, String positionSize) = Initialize;
  const factory ReverseOrderConfirmEvent.updateTicker(SingleTicker singleTicker) = UpdateTicker;
  const factory ReverseOrderConfirmEvent.submitReverseOrder(String positionId) = SubmitReverseOrder;
  const factory ReverseOrderConfirmEvent.positionClosed(String positionId) = PositionClosed;
  const factory ReverseOrderConfirmEvent.saveDontShowReverseOrderConfirm() = SaveDontShowReverseOrderConfirm;
}
