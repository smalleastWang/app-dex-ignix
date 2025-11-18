import 'package:ignix/core/utils/fee_mode_utils.dart';
import 'package:ignix/core/utils/open_order_type_utils.dart';
import 'package:ignix/core/utils/order_type_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/core/utils/position_mode_utils.dart';
import 'package:ignix/core/utils/position_type_utils.dart';
import 'package:ignix/core/utils/tpsl_type_utils.dart';
import 'package:ignix/domain/shared/entities/single_ticker.dart';
import 'package:ignix/domain/user/entities/cross_equity_item.dart';
import 'package:ignix/domain/user/entities/position_item.dart';
import 'package:ignix/domain/user/entities/trade_fill_item.dart';
import 'package:ignix/domain/user/entities/user_assets.dart';
import 'package:ignix/ui/trade/bloc/trade_state.dart';
import 'package:ignix/ui/trade/widget/k_line/types/candlestick_style_type.dart';
import 'package:ignix/ui/trade/widget/k_line/types/indicator_type.dart';
import 'package:ignix/ui/trade/widget/k_line/types/sub_chart_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trade_event.freezed.dart';

@freezed
abstract class TradeEvent with _$TradeEvent {
  const factory TradeEvent.initialize(String? pairId) = Initialize;

  const factory TradeEvent.updateTicker(String pairId, SingleTicker singleTicker) = UpdateTicker;

  const factory TradeEvent.updatePositions(List<PositionItem> newPositions) = UpdatePositions;

  const factory TradeEvent.updateUserAssets(UserAssets userAssets) = UpdateUserAssets;

  const factory TradeEvent.updateLeverage(String leverage) = UpdateLeverage;

  const factory TradeEvent.updatePositionMode(PositionMode positionMode) = UpdatePositionMode;

  const factory TradeEvent.updateCollateralCoin(TradeCollateralListItem collateral) = UpdateCollateralCoin;

  const factory TradeEvent.updateOrderType(OrderType orderType) = UpdateOrderType;

  const factory TradeEvent.updateOpenOrderType(OpenOrderType openOrderType) = UpdateOpenOrderType;

  const factory TradeEvent.updateLimitOrderPrice(String limitOrderPrice) = UpdateLimitOrderPrice;

  const factory TradeEvent.updateCollateralAmountOfU(String collateralAmountOfU) = UpdateCollateralAmountOfU;

  const factory TradeEvent.updateTpSlType(TpSlType tpslType) = UpdateTpSlType;

  const factory TradeEvent.updateTakeProfit(String takeProfit) = UpdateTakeProfit;

  const factory TradeEvent.updateStopLoss(String stopLoss) = UpdateStopLoss;

  const factory TradeEvent.updatePositionType(PositionType positionType) = UpdatePositionType;

  const factory TradeEvent.updateFeeMode(FeeMode feeMode) = UpdateFeeMode;

  const factory TradeEvent.updateClosePositionSize(String closePositionSize) = UpdateClosePositionSize;

  const factory TradeEvent.setClosePositionSizeToMax() = SetClosePositionSizeToMax;

  const factory TradeEvent.submitOpenOrder(OrderWay orderWay) = SubmitOpenOrder;

  const factory TradeEvent.submitCloseOrder(OrderWay orderWay) = SubmitCloseOrder;

  const factory TradeEvent.changeFavState() = ChangeFavState;

  const factory TradeEvent.updateCrossEquity(Map<String, CrossEquityItem> crossEquity) = UpdateCrossEquity;

  const factory TradeEvent.updateKLineGranularity(String value) = UpdateKLineGranularity;

  const factory TradeEvent.updateKLineMainIndicator(IndicatorType? value) = UpdateKLineMainIndicator;

  const factory TradeEvent.updateKLineSubIndicator(SubChartType? value) = UpdateKLineSubIndicator;

  const factory TradeEvent.updateKLineCandlestickStyle(CandlestickStyleType? value) = UpdateKLineCandlestickStyle;

  const factory TradeEvent.toggleShowOrderConfirm() = ToggleShowOrderConfirm;

  const factory TradeEvent.disableShowOrderConfirm() = DisableShowOrderConfirm;

  const factory TradeEvent.updateTradeFill(TradeFillItem tradeFill) = UpdateTradeFill;

  const factory TradeEvent.updateNewMaxLeverage(int currentMaxLeverage, int newMaxLeverage) = UpdateNewMaxLeverage;

  const factory TradeEvent.toggleUseAutoSwitchToMaxLeverage() = ToggleUseAutoSwitchToMaxLeverage;

  const factory TradeEvent.updateCollateral(String pairId) = UpdateCollateral;

  const factory TradeEvent.toggleMaxLeverageChangeAlert() = ToggleMaxLeverageChangeAlert;
}
