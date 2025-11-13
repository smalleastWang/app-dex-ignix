import 'package:iginx/core/utils/tpsl_type_utils.dart';
import 'package:iginx/domain/pool/entities/pair_list_item.dart';
import 'package:iginx/domain/user/entities/cross_equity_item.dart';
import 'package:iginx/domain/user/entities/position_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'active_position_event.freezed.dart';

@freezed
abstract class ActivePositionEvent with _$ActivePositionEvent {
  const factory ActivePositionEvent.initial() = Initial;

  const factory ActivePositionEvent.reverse(String positionId) = Reverse;

  const factory ActivePositionEvent.close(PositionItem positionItem, {String? closePositionSize}) = Close;

  const factory ActivePositionEvent.saveDontShowCloseOrderConfirm() = SaveDontShowCloseOrderConfirm;

  const factory ActivePositionEvent.updateTpSlType(String positionId, TpSlType tpSlType) = UpdateTpSlType;

  const factory ActivePositionEvent.updateTakeProfit(String positionId, String takeProfit) = UpdateTakeProfit;

  const factory ActivePositionEvent.updateStopLoss(String positionId, String stopLoss) = UpdateStopLoss;

  const factory ActivePositionEvent.clearTpSl(String positionId) = ClearTpSl;

  const factory ActivePositionEvent.submitTpSl(String positionId) = SubmitTpSl;

  const factory ActivePositionEvent.updateCollateral(String positionId, bool isAdd, String collateral) =
      UpdateCollateral;

  const factory ActivePositionEvent.submitCollateral(String positionId, bool isAdd) = SubmitCollateral;

  const factory ActivePositionEvent.updatePairPrice(List<PairListItem> pairs) = UpdatePairPrice;

  const factory ActivePositionEvent.updatePositions(List<PositionItem> positions) = UpdatePositions;

  const factory ActivePositionEvent.updateSinglePosition(PositionItem position) = UpdateSinglePosition;

  const factory ActivePositionEvent.resetTpsl(String positionId) = ResetTpsl;

  const factory ActivePositionEvent.updateTargetPositionSize(String positionId, String targetPositionSize) =
      UpdateTargetPositionSize;

  const factory ActivePositionEvent.updateTargetPositionSizeByPercentage(String positionId, String percentage) =
      UpdateTargetPositionSizeByPercentage;

  const factory ActivePositionEvent.updateCrossEquity(Map<String, CrossEquityItem> crossEquity) = UpdateCrossEquity;
}
