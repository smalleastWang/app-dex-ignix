import 'package:ignix/core/utils/tpsl_type_utils.dart';
import 'package:ignix/domain/shared/entities/single_ticker.dart';
import 'package:ignix/domain/user/entities/position_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'position_detail_event.freezed.dart';

@freezed
abstract class PositionDetailEvent with _$PositionDetailEvent {
  const factory PositionDetailEvent.initialize({required String positionId, PositionItem? newPositionItem}) =
      Initialize;

  const factory PositionDetailEvent.updateTicker(SingleTicker singleTicker) = UpdateTicker;

  const factory PositionDetailEvent.updateTpSlType(TpSlType tpSlType) = UpdateTpSlType;

  const factory PositionDetailEvent.updateTakeProfit(String takeProfit) = UpdateTakeProfit;

  const factory PositionDetailEvent.updateStopLoss(String stopLoss) = UpdateStopLoss;

  const factory PositionDetailEvent.clearTpSl() = ClearTpSl;

  const factory PositionDetailEvent.submitTpSl() = SubmitTpSl;

  const factory PositionDetailEvent.updateCollateral(bool isAdd, String collateral) = UpdateCollateral;

  const factory PositionDetailEvent.submitCollateral(bool isAdd) = SubmitCollateral;

  const factory PositionDetailEvent.reverse() = Reverse;

  const factory PositionDetailEvent.closePosition(String? percentage) = ClosePosition;

  const factory PositionDetailEvent.disableShowOrderConfirm() = DisableShowOrderConfirm;
}
