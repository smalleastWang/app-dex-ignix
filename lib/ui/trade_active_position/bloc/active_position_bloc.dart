import 'dart:async';

import 'package:iginx/calculator/tpsl.dart';
import 'package:iginx/calculator/unrealized_pnl.dart';
import 'package:iginx/core/constants.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/fee_mode_utils.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/core/utils/order_type_utils.dart';
import 'package:iginx/core/utils/order_way_utils.dart';
import 'package:iginx/core/utils/position_type_utils.dart';
import 'package:iginx/core/utils/tpsl_type_utils.dart';
import 'package:iginx/data/user/models/submit_order_request.dart';
import 'package:iginx/data/user/models/submit_update_position_collateral_request.dart';
import 'package:iginx/data/user/models/submit_update_position_tp_sl_request.dart';
import 'package:iginx/domain/user/entities/position_item.dart';
import 'package:iginx/domain/user/usecase/get_open_order_confirm_use_case.dart';
import 'package:iginx/domain/user/usecase/reverse_order_use_case.dart';
import 'package:iginx/domain/user/usecase/save_show_order_confirm_use_case.dart';
import 'package:iginx/domain/user/usecase/submit_market_price_close_order_use_case.dart';
import 'package:iginx/domain/user/usecase/submit_update_position_collateral_use_case.dart';
import 'package:iginx/domain/user/usecase/submit_update_position_tpsl_use_case.dart';
import 'package:iginx/service/account_cross_equity_service.dart';
import 'package:iginx/service/account_position_service.dart';
import 'package:iginx/service/decimal_config_service.dart';
import 'package:iginx/service/pair_service.dart';
import 'package:iginx/service/trading_config_service.dart';
import 'package:iginx/ui/common/bloc/toast/message.dart';
import 'package:iginx/ui/trade_active_position/bloc/active_position_event.dart';
import 'package:iginx/ui/trade_active_position/bloc/active_position_state.dart';
import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:async/async.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';

class ActivePositionBloc extends Bloc<ActivePositionEvent, ActivePositionState> {
  final PairService _pairService;
  final AccountPositionService _accountPositionService;
  final ReverseOrderUseCase _reverseOrderUseCase;
  final SubmitMarketPriceCloseOrderUseCase _submitMarketPriceCloseOrderUseCase;
  final GetShowOrderConfirmUseCase _getShowOrderConfirmUseCase;
  final SaveShowOrderConfirmUseCase _saveShowOrderConfirmUseCase;
  final TradingConfigService _tradingConfigService;
  final SubmitUpdatePositionTpslUseCase _submitUpdatePositionTpslUseCase;
  final SubmitUpdatePositionCollateralUseCase _submitUpdatePositionCollateralUseCase;
  final DecimalConfigService _decimalConfigService;
  final AccountCrossEquityService _accountCrossEquityService;

  StreamSubscription<ActivePositionEvent>? _streamGroup;

  ActivePositionBloc(
    this._pairService,
    this._accountPositionService,
    this._reverseOrderUseCase,
    this._submitMarketPriceCloseOrderUseCase,
    this._getShowOrderConfirmUseCase,
    this._saveShowOrderConfirmUseCase,
    this._tradingConfigService,
    this._submitUpdatePositionTpslUseCase,
    this._submitUpdatePositionCollateralUseCase,
    this._decimalConfigService,
    this._accountCrossEquityService,
  ) : super(ActivePositionState()) {
    on<Initial>(_onInitial, transformer: sequential());
    on<Reverse>(_onReverse, transformer: sequential());
    on<Close>(_onClose, transformer: sequential());
    on<UpdateTpSlType>(_onUpdateTpSlType, transformer: sequential());
    on<UpdateTakeProfit>(_onUpdateTakeProfit, transformer: sequential());
    on<UpdateStopLoss>(_onUpdateStopLoss, transformer: sequential());
    on<ClearTpSl>(_onClearTpSl, transformer: sequential());
    on<SubmitTpSl>(_onSubmitTpSl, transformer: sequential());
    on<UpdateCollateral>(_onUpdateCollateral, transformer: sequential());
    on<SubmitCollateral>(_onSubmitCollateral, transformer: sequential());
    on<SaveDontShowCloseOrderConfirm>(_onSaveDontShowCloseOrderConfirm, transformer: sequential());
    on<UpdatePositions>(_onUpdatePositions, transformer: sequential());
    on<UpdateSinglePosition>(_onUpdateSinglePosition, transformer: sequential());
    on<UpdatePairPrice>(_onUpdatePairPrice, transformer: sequential());
    on<ResetTpsl>(_onResetTpsl, transformer: sequential());
    on<UpdateTargetPositionSize>(_onUpdateTargetPositionSize, transformer: sequential());
    on<UpdateTargetPositionSizeByPercentage>(_onUpdateTargetPositionSizeByPercentage, transformer: sequential());
    on<UpdateCrossEquity>(_onUpdateCrossEquity, transformer: sequential());
  }

  Future<void> _onInitial(Initial event, Emitter<ActivePositionState> emit) async {
    _streamGroup?.cancel();
    _streamGroup = StreamGroup.merge([
      _accountPositionService.getPositionWhenSocketStateChangeStream().map((e) {
        return ActivePositionEvent.updatePositions(e);
      }),
      _accountPositionService.getPositionsStream().map((e) {
        return ActivePositionEvent.updatePositions(e);
      }),
      _accountPositionService.getSinglePositionStream().map((e) {
        return ActivePositionEvent.updateSinglePosition(e);
      }),
      _pairService.pairStream.stream.map((e) {
        return ActivePositionEvent.updatePairPrice(e);
      }),
      _accountCrossEquityService.getCrossEquityStream().map((e) {
        return ActivePositionEvent.updateCrossEquity(e);
      }),
    ]).listen(add);

    await _accountPositionService.forceRefresh();
  }

  FutureOr<void> _onUpdatePositions(UpdatePositions event, Emitter<ActivePositionState> emit) async {
    emit(state.copyWith(isShowCloseOrderConfirm: await _getShowOrderConfirmUseCase.call(params: null)));

    final newPositions = event.positions;
    final result = newPositions.map(
      (positionItem) {
        final pair = _pairService.queryByPairId(positionItem.pairId);
        final indexPrice = pair?.price.ifNullOrEmpty("0") ?? "0";

        final tpPrice = positionItem.tpPrice;
        final slPrice = positionItem.slPrice;

        String? tpPnl;
        String? slPnl;
        if (OrderWayUtils.isLongByType(positionItem.side)) {
          if (!tpPrice.isNullOrEmpty() && !NumberUtils.isZero(tpPrice)) {
            tpPnl = TpslPriceToPnl.calculateLongTpByPrice(
              tpPrice: tpPrice!,
              positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
              entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
            );
          }
          if (!slPrice.isNullOrEmpty() && !NumberUtils.isZero(slPrice)) {
            slPnl = TpslPriceToPnl.calculateLongSlByPrice(
              stopLossPrice: slPrice!,
              positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
              entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
            );
          }
        } else {
          if (!tpPrice.isNullOrEmpty() && !NumberUtils.isZero(tpPrice)) {
            tpPnl = TpslPriceToPnl.calculateShortTpByPrice(
              tpPrice: tpPrice!,
              positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
              entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
            );
          }
          if (!slPrice.isNullOrEmpty() && !NumberUtils.isZero(slPrice)) {
            slPnl = TpslPriceToPnl.calculateShortSlByPrice(
              stopLossPrice: slPrice!,
              positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
              entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
            );
          }
        }

        final collateralPrice = _pairService.queryByPairId(positionItem.coinCode)?.price.ifNullOrEmpty("1") ?? "1";
        final collateralOfU = NumberUtils.multiply(
            NumberUtils.sub(
              positionItem.im.ifNullOrEmpty("0"),
              positionItem.accFundingFee.ifNullOrEmpty("0"),
            ),
            collateralPrice);

        final unrealizedPnl = UnrealizedPnl.calculateUnrealizedPnl(
          feeMode: FeeModeUtils.convert(positionItem.feeMode),
          entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
          indexPrice: indexPrice,
          collateralOfU: collateralOfU,
          positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
          feeConfig: positionItem.feeConfig!,
          orderWay: OrderWayUtils.convert(positionItem.side),
        );

        final threshold = _tradingConfigService.getThresholdByPairId(positionItem.pairId);
        final entryPrice = positionItem.holdAv.ifNullOrEmpty("0");

        final priceChange = NumberUtils.sub(indexPrice, entryPrice);
        final priceChangeRatio = NumberUtils.divide(priceChange, entryPrice);
        final priceVolatility = NumberUtils.abs(priceChangeRatio);

        final pnl = NumberUtils.compareStringNumbers(priceVolatility, threshold) == CompareResult.greater
            ? unrealizedPnl.pnlWithPBefore
            : unrealizedPnl.pnlWithPClose;
        final roi = NumberUtils.compareStringNumbers(priceVolatility, threshold) == CompareResult.greater
            ? unrealizedPnl.roiWithPBefore
            : unrealizedPnl.roiWithPClose;

        PositionItem newPositionItem = positionItem;
        if (PositionTypeUtils.isCross(PositionTypeUtils.convert(positionItem.marginType))) {
          newPositionItem = positionItem.copyWith(liqPrice: "--");
        }

        return PositionItemWrap(
          isExecuting: false,
          decimal: _decimalConfigService.queryByPairId(positionItem.pairId).priceDecimal.toString(),
          position: newPositionItem,
          roi: roi,
          pnl: pnl,
          indexPrice: indexPrice,
          im: (NumberUtils.isZero(positionItem.im)
              ? "--"
              : NumberUtils.formatThousandSeparator(
                  positionItem.im ?? "--",
                  decimalDigits: NumberUtils.getDecimalPlaces(positionItem.im ?? "0"),
                )),
          positionMmr: "--",
          userEnterPositionParams: UserEnterPositionParams(
            leverage: 0,
            stopLoss: slPrice.ifNullOrEmpty(""),
            takeProfit: tpPrice.ifNullOrEmpty(""),
            tpslType: TpSlType.price,
            addCollateral: "",
            removeCollateral: "",
            targetPositionSize: NumberUtils.isZero(positionItem.tpSize.ifNullOrEmpty("0"))
                ? positionItem.holdSize.ifNullOrEmpty("0")
                : positionItem.tpSize.ifNullOrEmpty("0"), // tpSize 现在与 slSize 相等，所以直接使用 tpSize
          ),
          calculatedPositionParams: CalculatedPositionParams(
            tpPnl: tpPnl,
            slPnl: slPnl,
            tpPrice: tpPrice,
            slPrice: slPrice,
            newCollateral: "",
            newLeverage: "",
          ),
        );
      },
    ).toList();

    emit(state.copyWith(positions: result));
  }

  FutureOr<void> _onUpdateSinglePosition(UpdateSinglePosition event, Emitter<ActivePositionState> emit) async {
    emit(state.copyWith(isShowCloseOrderConfirm: await _getShowOrderConfirmUseCase.call(params: null)));

    final currentPositions = List<PositionItemWrap>.from(state.positions);

    final newPosition = event.position;
    if (newPosition.isClosed) {
      currentPositions.removeWhere((item) => item.position.id == newPosition.id);
    } else {
      final positionItem = newPosition;
      final pair = _pairService.queryByPairId(positionItem.pairId);
      final indexPrice = pair?.price.ifNullOrEmpty("0") ?? "0";

      final tpPrice = positionItem.tpPrice.ifNullOrEmpty("0") == "0" ? null : positionItem.tpPrice;
      final slPrice = positionItem.slPrice.ifNullOrEmpty("0") == "0" ? null : positionItem.slPrice;

      String? tpPnl;
      String? slPnl;
      if (OrderWayUtils.isLongByType(positionItem.side)) {
        if (!tpPrice.isNullOrEmpty() && !NumberUtils.isZero(tpPrice)) {
          tpPnl = TpslPriceToPnl.calculateLongTpByPrice(
            tpPrice: tpPrice!,
            positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
            entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
          );
        }
        if (!slPrice.isNullOrEmpty() && !NumberUtils.isZero(slPrice)) {
          slPnl = TpslPriceToPnl.calculateLongSlByPrice(
            stopLossPrice: slPrice!,
            positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
            entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
          );
        }
      } else {
        if (!tpPrice.isNullOrEmpty() && !NumberUtils.isZero(tpPrice)) {
          tpPnl = TpslPriceToPnl.calculateShortTpByPrice(
            tpPrice: tpPrice!,
            positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
            entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
          );
        }
        if (!slPrice.isNullOrEmpty() && !NumberUtils.isZero(slPrice)) {
          slPnl = TpslPriceToPnl.calculateShortSlByPrice(
            stopLossPrice: slPrice!,
            positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
            entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
          );
        }
      }

      final collateralPrice = _pairService.queryByPairId(positionItem.coinCode)?.price.ifNullOrEmpty("1") ?? "1";
      final collateralOfU = NumberUtils.multiply(
          NumberUtils.sub(
            positionItem.im.ifNullOrEmpty("0"),
            positionItem.accFundingFee.ifNullOrEmpty("0"),
          ),
          collateralPrice);

      final unrealizedPnl = UnrealizedPnl.calculateUnrealizedPnl(
        feeMode: FeeModeUtils.convert(positionItem.feeMode),
        entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
        indexPrice: indexPrice,
        collateralOfU: collateralOfU,
        positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
        feeConfig: positionItem.feeConfig!,
        orderWay: OrderWayUtils.convert(positionItem.side),
      );

      final threshold = _tradingConfigService.getThresholdByPairId(positionItem.pairId);
      final entryPrice = positionItem.holdAv.ifNullOrEmpty("0");

      final priceChange = NumberUtils.sub(indexPrice, entryPrice);
      final priceChangeRatio = NumberUtils.divide(priceChange, entryPrice);
      final priceVolatility = NumberUtils.abs(priceChangeRatio);

      final pnl = NumberUtils.compareStringNumbers(priceVolatility, threshold) == CompareResult.greater
          ? unrealizedPnl.pnlWithPBefore
          : unrealizedPnl.pnlWithPClose;
      final roi = NumberUtils.compareStringNumbers(priceVolatility, threshold) == CompareResult.greater
          ? unrealizedPnl.roiWithPBefore
          : unrealizedPnl.roiWithPClose;

      PositionItem newPositionItem = positionItem;
      if (PositionTypeUtils.isCross(PositionTypeUtils.convert(positionItem.marginType))) {
        newPositionItem = positionItem.copyWith(liqPrice: "--");
      }

      final calculatedPosition = PositionItemWrap(
          isExecuting:
              currentPositions.firstWhereOrNull((item) => item.position.id == positionItem.id)?.isExecuting ?? false,
          decimal: _decimalConfigService.queryByPairId(positionItem.pairId).priceDecimal.toString(),
          position: newPositionItem,
          roi: roi,
          pnl: pnl,
          indexPrice: indexPrice,
          im: (NumberUtils.isZero(positionItem.im)
              ? "--"
              : NumberUtils.formatThousandSeparator(
                  positionItem.im ?? "--",
                  decimalDigits: NumberUtils.getDecimalPlaces(positionItem.im ?? "0"),
                )),
          positionMmr: "--",
          userEnterPositionParams: UserEnterPositionParams(
            leverage: 0,
            stopLoss: slPrice.ifNullOrEmpty(""),
            takeProfit: tpPrice.ifNullOrEmpty(""),
            tpslType: TpSlType.price,
            addCollateral: "",
            removeCollateral: "",
            targetPositionSize: NumberUtils.isZero(positionItem.tpSize.ifNullOrEmpty("0"))
                ? positionItem.holdSize.ifNullOrEmpty("0")
                : positionItem.tpSize.ifNullOrEmpty("0"), // tpSize 现在与 slSize 相等，所以直接使用 tpSize
          ),
          calculatedPositionParams: CalculatedPositionParams(
            tpPnl: tpPnl,
            slPnl: slPnl,
            tpPrice: tpPrice,
            slPrice: slPrice,
            newCollateral: "",
            newLeverage: "",
          ));

      final existingIndex = currentPositions.indexWhere((item) => item.position.id == newPosition.id);
      if (existingIndex != -1) {
        currentPositions[existingIndex] = calculatedPosition;
      } else {
        currentPositions.insert(0, calculatedPosition);
      }
    }

    emit(state.copyWith(positions: currentPositions));
  }

  FutureOr<void> _onUpdatePairPrice(UpdatePairPrice event, Emitter<ActivePositionState> emit) async {
    final currentPositions = List<PositionItemWrap>.from(state.positions);

    final pairItems = event.pairs;
    final result = currentPositions.map(
      (item) {
        final positionItem = item.position;

        final pair = pairItems.singleWhereOrNull((pair) => pair.pairId == positionItem.pairId);
        final indexPrice = pair?.price.ifNullOrEmpty("0") ?? "0";

        final collateralPrice = _pairService.queryByPairId(positionItem.coinCode)?.price.ifNullOrEmpty("1") ?? "1";
        final collateralOfU = NumberUtils.multiply(
            NumberUtils.sub(
              positionItem.im.ifNullOrEmpty("0"),
              positionItem.accFundingFee.ifNullOrEmpty("0"),
            ),
            collateralPrice);

        final unrealizedPnl = UnrealizedPnl.calculateUnrealizedPnl(
          feeMode: FeeModeUtils.convert(positionItem.feeMode),
          entryPrice: positionItem.holdAv.ifNullOrEmpty("0"),
          indexPrice: indexPrice,
          collateralOfU: collateralOfU,
          positionSize: positionItem.holdSize.ifNullOrEmpty("0"),
          feeConfig: positionItem.feeConfig!,
          orderWay: OrderWayUtils.convert(positionItem.side),
        );

        final threshold = _tradingConfigService.getThresholdByPairId(positionItem.pairId);
        final entryPrice = positionItem.holdAv.ifNullOrEmpty("0");

        final priceChange = NumberUtils.sub(indexPrice, entryPrice);
        final priceChangeRatio = NumberUtils.divide(priceChange, entryPrice);
        final priceVolatility = NumberUtils.abs(priceChangeRatio);

        final pnl = NumberUtils.compareStringNumbers(priceVolatility, threshold) == CompareResult.greater
            ? unrealizedPnl.pnlWithPBefore
            : unrealizedPnl.pnlWithPClose;
        final roi = NumberUtils.compareStringNumbers(priceVolatility, threshold) == CompareResult.greater
            ? unrealizedPnl.roiWithPBefore
            : unrealizedPnl.roiWithPClose;

        return item.copyWith(
          roi: roi,
          pnl: pnl,
          indexPrice: indexPrice,
        );
      },
    ).toList();

    emit(state.copyWith(positions: result));
  }

  @override
  Future<void> close() {
    _streamGroup?.cancel();
    return super.close();
  }

  FutureOr<void> _onReverse(Reverse event, Emitter<ActivePositionState> emit) async {
    (await _reverseOrderUseCase.call(params: event.positionId)).fold(
      (failure) {
        _emitMessage(emit, ActivePositionMessageType.failureSubmitReverseOrder, extra: [failure.message]);
      },
      (result) {
        _emitMessage(emit, ActivePositionMessageType.successSubmitReverseOrder, isError: false);
      },
    );
  }

  FutureOr<void> _onClose(Close event, Emitter<ActivePositionState> emit) async {
    if (state.positions.firstWhereOrNull((item) => item.position.id == event.positionItem.id)?.isExecuting ?? false) {
      return;
    }

    emit(state.copyWith(
      positions: state.positions.map((item) {
        if (item.position.id == event.positionItem.id) {
          return item.copyWith(isExecuting: true);
        }
        return item;
      }).toList(),
    ));

    (await _submitMarketPriceCloseOrderUseCase.call(
      params: SubmitMarketPriceCloseOrderRequest(
        poolId: event.positionItem.poolId!,
        pairId: event.positionItem.pairId!,
        orderWay:
            OrderWayUtils.isLongByType(event.positionItem.side) ? OrderWay.closeLong.type : OrderWay.closeShort.type,
        marginType: event.positionItem.marginType!,
        coinCode: event.positionItem.coinCode!,
        orderType: OrderType.market.type,
        size: event.closePositionSize ?? event.positionItem.holdSize!,
        requestId: DateTime.now().millisecondsSinceEpoch,
        positionMode: event.positionItem.positionMode!,
        positionId: event.positionItem.id!,
      ),
    ))
        .fold(
      (failure) async {
        _emitMessage(emit, ActivePositionMessageType.failureSubmitCloseOrder, extra: [failure.message]);
        // 延迟1秒后重置 isExecuting 状态
        await Future.delayed(const Duration(seconds: 1));
        emit(state.copyWith(
          positions: state.positions.map((item) {
            return item.copyWith(isExecuting: false);
          }).toList(),
        ));
      },
      (result) async {
        // 延迟1秒后重置 isExecuting 状态
        await Future.delayed(const Duration(seconds: 1));
        emit(state.copyWith(
          positions: state.positions.map((item) {
            return item.copyWith(isExecuting: false);
          }).toList(),
        ));
      },
    );
  }

  FutureOr<void> _onUpdateTpSlType(UpdateTpSlType event, Emitter<ActivePositionState> emit) {
    final positionItemWrap = state.positions.firstWhereOrNull((element) => element.position.id == event.positionId);
    if (positionItemWrap == null) return null;

    emit(
      state.copyWith(
        positions: state.positions.map((item) {
          if (item.position.id == event.positionId) {
            return item.copyWith(
              userEnterPositionParams: item.userEnterPositionParams.copyWith(tpslType: event.tpSlType),
            );
          }
          return item;
        }).toList(),
      ),
    );
  }

  FutureOr<void> _onUpdateTakeProfit(UpdateTakeProfit event, Emitter<ActivePositionState> emit) {
    final positionItemWrap = state.positions.firstWhereOrNull((element) => element.position.id == event.positionId);
    if (positionItemWrap == null) return null;

    final isPriceType = TpSlTypeUtils.isPrice(positionItemWrap.userEnterPositionParams.tpslType);
    final isLong = OrderWayUtils.isLongByType(positionItemWrap.position.side);

    String tpPrice;
    String tpPnl;

    final takeProfit = NumberUtils.clearNumberComma(event.takeProfit);

    // 如果是 Price 模式，需要计算 PNL 展示到 Est. Profit
    if (!takeProfit.isNullOrEmpty() && !NumberUtils.isZero(takeProfit)) {
      if (isPriceType) {
        tpPrice = takeProfit;
        tpPnl = isLong
            ? TpslPriceToPnl.calculateLongTpByPrice(
                tpPrice: takeProfit,
                positionSize: positionItemWrap.position.holdSize.ifNullOrEmpty("0"),
                entryPrice: positionItemWrap.position.holdAv.ifNullOrEmpty("0"),
              )
            : TpslPriceToPnl.calculateShortTpByPrice(
                tpPrice: takeProfit,
                positionSize: positionItemWrap.position.holdSize.ifNullOrEmpty("0"),
                entryPrice: positionItemWrap.position.holdAv.ifNullOrEmpty("0"),
              );
      }
      // 如果是 PNL 模式，需要计算 Price 展示到 Trigger Price
      else {
        tpPrice = isLong
            ? TpslPnlToPrice.calculateLongTpByPnl(
                takeProfitAmount: takeProfit,
                positionSize: positionItemWrap.position.holdSize.ifNullOrEmpty("0"),
                entryPrice: positionItemWrap.position.holdAv.ifNullOrEmpty("0"),
              )
            : TpslPnlToPrice.calculateShortTpByPnl(
                takeProfitAmount: takeProfit,
                positionSize: positionItemWrap.position.holdSize.ifNullOrEmpty("0"),
                entryPrice: positionItemWrap.position.holdAv.ifNullOrEmpty("0"),
              );
        tpPnl = takeProfit;
      }
    } else {
      tpPrice = "";
      tpPnl = "";
    }

    emit(
      state.copyWith(
        positions: state.positions.map((item) {
          if (item.position.id == event.positionId) {
            return item.copyWith(
              userEnterPositionParams: item.userEnterPositionParams.copyWith(takeProfit: takeProfit),
              calculatedPositionParams: item.calculatedPositionParams.copyWith(tpPrice: tpPrice, tpPnl: tpPnl),
            );
          }
          return item;
        }).toList(),
      ),
    );
  }

  FutureOr<void> _onUpdateStopLoss(UpdateStopLoss event, Emitter<ActivePositionState> emit) {
    final positionItemWrap = state.positions.firstWhereOrNull((element) => element.position.id == event.positionId);
    if (positionItemWrap == null) return null;

    final isPriceType = TpSlTypeUtils.isPrice(positionItemWrap.userEnterPositionParams.tpslType);
    final isLong = OrderWayUtils.isLongByType(positionItemWrap.position.side);

    String slPrice;
    String slPnl;

    final stopLoss = NumberUtils.clearNumberComma(event.stopLoss);
    if (!stopLoss.isNullOrEmpty() && !NumberUtils.isZero(stopLoss)) {
      if (isPriceType) {
        slPrice = stopLoss;
        slPnl = isLong
            ? TpslPriceToPnl.calculateLongSlByPrice(
                stopLossPrice: stopLoss,
                positionSize: positionItemWrap.position.holdSize.ifNullOrEmpty("0"),
                entryPrice: positionItemWrap.position.holdAv.ifNullOrEmpty("0"),
              )
            : TpslPriceToPnl.calculateShortSlByPrice(
                stopLossPrice: stopLoss,
                positionSize: positionItemWrap.position.holdSize.ifNullOrEmpty("0"),
                entryPrice: positionItemWrap.position.holdAv.ifNullOrEmpty("0"),
              );
      } else {
        slPrice = isLong
            ? TpslPnlToPrice.calculateLongSlByLoss(
                lossAmount: NumberUtils.abs(stopLoss),
                entryPrice: positionItemWrap.position.holdAv.ifNullOrEmpty("0"),
                bufferRate: positionItemWrap.position.feeConfig?.bufferRate ?? TradeConfigConstants.minBufferRate,
                leverage: positionItemWrap.position.leverage.ifNullOrEmpty("0"),
                margin: positionItemWrap.position.im.ifNullOrEmpty("0"))
            : TpslPnlToPrice.calculateShortSlByLoss(
                lossAmount: NumberUtils.abs(stopLoss),
                entryPrice: positionItemWrap.position.holdAv.ifNullOrEmpty("0"),
                bufferRate: positionItemWrap.position.feeConfig?.bufferRate ?? TradeConfigConstants.minBufferRate,
                leverage: positionItemWrap.position.leverage.ifNullOrEmpty("0"),
                margin: positionItemWrap.position.im.ifNullOrEmpty("0"));
        slPnl = stopLoss;
      }
    } else {
      slPrice = "";
      slPnl = "";
    }

    emit(
      state.copyWith(
        positions: state.positions.map((item) {
          if (item.position.id == event.positionId) {
            return item.copyWith(
              userEnterPositionParams: item.userEnterPositionParams.copyWith(stopLoss: stopLoss),
              calculatedPositionParams: item.calculatedPositionParams.copyWith(slPrice: slPrice, slPnl: slPnl),
            );
          }
          return item;
        }).toList(),
      ),
    );
  }

  FutureOr<void> _onClearTpSl(ClearTpSl event, Emitter<ActivePositionState> emit) {
    final positionItemWrap = state.positions.firstWhereOrNull((element) => element.position.id == event.positionId);
    if (positionItemWrap == null) return null;

    emit(
      state.copyWith(
        positions: state.positions.map((item) {
          if (item.position.id == event.positionId) {
            return item.copyWith(
              userEnterPositionParams: item.userEnterPositionParams.copyWith(takeProfit: "", stopLoss: ""),
              calculatedPositionParams: item.calculatedPositionParams.copyWith(
                tpPrice: null,
                tpPnl: null,
                slPrice: null,
                slPnl: null,
              ),
            );
          }
          return item;
        }).toList(),
      ),
    );
  }

  FutureOr<void> _onSubmitTpSl(SubmitTpSl event, Emitter<ActivePositionState> emit) async {
    final positionItemWrap = state.positions.firstWhereOrNull((element) => element.position.id == event.positionId);
    if (positionItemWrap == null) return null;

    (await _submitUpdatePositionTpslUseCase.call(
            params: SubmitUpdatePositionTpSlRequest(
      slPrice: positionItemWrap.calculatedPositionParams.slPrice?.ifNullOrZeroToNull(),
      tpPrice: positionItemWrap.calculatedPositionParams.tpPrice?.ifNullOrZeroToNull(),
      positionId: positionItemWrap.position.id,
      size: positionItemWrap.userEnterPositionParams.targetPositionSize.ifNullOrEmpty("0"),
    )))
        .fold(
      (error) {
        _emitMessage(emit, ActivePositionMessageType.failureSubmitTpSl, isError: true, extra: [error.message]);
      },
      (response) {
        _emitMessage(emit, ActivePositionMessageType.successSubmitTpSl, isError: false);
        _accountPositionService.forceRefresh();
      },
    );
  }

  FutureOr<void> _onUpdateCollateral(UpdateCollateral event, Emitter<ActivePositionState> emit) {
    final positionItemWrap = state.positions.firstWhereOrNull((element) => element.position.id == event.positionId);
    if (positionItemWrap == null) return null;

    final collateral = event.collateral.ifNullOrEmpty("0");

    if (event.isAdd) {
      emit(
        state.copyWith(
          positions: state.positions.map((item) {
            if (item.position.id == event.positionId) {
              return item.copyWith(
                userEnterPositionParams: item.userEnterPositionParams.copyWith(addCollateral: collateral),
                calculatedPositionParams: item.calculatedPositionParams.copyWith(
                  newCollateral: NumberUtils.formatFixed(
                    NumberUtils.add(
                      positionItemWrap.position.im.ifNullOrEmpty("0"),
                      collateral,
                    ),
                  ),
                  newLeverage: NumberUtils.round(
                    NumberUtils.divide(
                      positionItemWrap.position.holdSize.ifNullOrEmpty("0"),
                      NumberUtils.add(
                        positionItemWrap.position.im.ifNullOrEmpty("0"),
                        collateral,
                      ),
                    ),
                    precision: 1,
                  ),
                ),
              );
            }
            return item;
          }).toList(),
        ),
      );
    } else {
      emit(
        state.copyWith(
          positions: state.positions.map((item) {
            if (item.position.id == event.positionId) {
              return item.copyWith(
                userEnterPositionParams: item.userEnterPositionParams.copyWith(removeCollateral: collateral),
                calculatedPositionParams: item.calculatedPositionParams.copyWith(
                  newCollateral: NumberUtils.formatFixed(
                    NumberUtils.sub(
                      positionItemWrap.position.im.ifNullOrEmpty("0"),
                      collateral,
                    ),
                  ),
                  newLeverage: NumberUtils.round(
                    NumberUtils.divide(
                      positionItemWrap.position.holdSize.ifNullOrEmpty("0"),
                      NumberUtils.sub(
                        positionItemWrap.position.im.ifNullOrEmpty("0"),
                        collateral,
                      ),
                    ),
                    precision: 1,
                  ),
                ),
              );
            }
            return item;
          }).toList(),
        ),
      );
    }
  }

  FutureOr<void> _onSubmitCollateral(SubmitCollateral event, Emitter<ActivePositionState> emit) async {
    final positionItemWrap = state.positions.firstWhereOrNull((element) => element.position.id == event.positionId);
    if (positionItemWrap == null) return null;

    final margin = event.isAdd
        ? NumberUtils.multiply(positionItemWrap.userEnterPositionParams.addCollateral, "1")
        : NumberUtils.multiply(positionItemWrap.userEnterPositionParams.removeCollateral, "-1");

    (await _submitUpdatePositionCollateralUseCase.call(
      params: SubmitUpdatePositionCollateralRequest(
        positionId: positionItemWrap.position.id,
        margin: margin,
      ),
    ))
        .fold(
      (error) {
        if (event.isAdd) {
          _emitMessage(emit, ActivePositionMessageType.failureSubmitAddCollateral,
              isError: true, extra: [error.message]);
        } else {
          _emitMessage(emit, ActivePositionMessageType.failureSubmitRemoveCollateral,
              isError: true, extra: [error.message]);
        }
      },
      (response) {
        if (event.isAdd) {
          _emitMessage(emit, ActivePositionMessageType.successSubmitAddCollateral, isError: false);
        } else {
          _emitMessage(emit, ActivePositionMessageType.successSubmitRemoveCollateral, isError: false);
        }

        _accountPositionService.forceRefresh();
      },
    );
  }

  Future<void> _emitMessage(
    Emitter<ActivePositionState> emit,
    ActivePositionMessageType messageType, {
    bool isError = true,
    List<dynamic>? extra,
  }) async {
    emit(state.copyWith(message: Message(type: messageType, isError: isError, extra: extra)));
    emit(state.copyWith(message: null));
  }

  Future<void> _onSaveDontShowCloseOrderConfirm(
      SaveDontShowCloseOrderConfirm event, Emitter<ActivePositionState> emit) async {
    emit(state.copyWith(isShowCloseOrderConfirm: false));
    _saveShowOrderConfirmUseCase.call(params: false);
  }

  Future<void> _onResetTpsl(ResetTpsl event, Emitter<ActivePositionState> emit) async {
    emit(
      state.copyWith(
        positions: state.positions.map(
          (positionItemWrap) {
            if (positionItemWrap.position.id != event.positionId) {
              return positionItemWrap;
            }
            final pair = _pairService.queryByPairId(positionItemWrap.position.pairId);
            final indexPrice = pair?.price.ifNullOrEmpty("0") ?? "0";

            final tpPrice = positionItemWrap.position.tpPrice;
            final slPrice = positionItemWrap.position.slPrice;

            String? tpPnl;
            String? slPnl;
            if (OrderWayUtils.isLongByType(positionItemWrap.position.side)) {
              if (!tpPrice.isNullOrEmpty() && !NumberUtils.isZero(tpPrice)) {
                tpPnl = TpslPriceToPnl.calculateLongTpByPrice(
                  tpPrice: tpPrice!,
                  positionSize: positionItemWrap.position.holdSize.ifNullOrEmpty("0"),
                  entryPrice: positionItemWrap.position.holdAv.ifNullOrEmpty("0"),
                );
              }
              if (!slPrice.isNullOrEmpty() && !NumberUtils.isZero(slPrice)) {
                slPnl = TpslPriceToPnl.calculateLongSlByPrice(
                  stopLossPrice: slPrice!,
                  positionSize: positionItemWrap.position.holdSize.ifNullOrEmpty("0"),
                  entryPrice: positionItemWrap.position.holdAv.ifNullOrEmpty("0"),
                );
              }
            } else {
              if (!tpPrice.isNullOrEmpty() && !NumberUtils.isZero(tpPrice)) {
                tpPnl = TpslPriceToPnl.calculateShortTpByPrice(
                  tpPrice: tpPrice!,
                  positionSize: positionItemWrap.position.holdSize.ifNullOrEmpty("0"),
                  entryPrice: positionItemWrap.position.holdAv.ifNullOrEmpty("0"),
                );
              }
              if (!slPrice.isNullOrEmpty() && !NumberUtils.isZero(slPrice)) {
                slPnl = TpslPriceToPnl.calculateShortSlByPrice(
                  stopLossPrice: slPrice!,
                  positionSize: positionItemWrap.position.holdSize.ifNullOrEmpty("0"),
                  entryPrice: positionItemWrap.position.holdAv.ifNullOrEmpty("0"),
                );
              }
            }

            final collateralPrice =
                _pairService.queryByPairId(positionItemWrap.position.coinCode)?.price.ifNullOrEmpty("1") ?? "1";
            final collateralOfU =
                NumberUtils.multiply(positionItemWrap.position.im.ifNullOrEmpty("0"), collateralPrice);

            final unrealizedPnl = UnrealizedPnl.calculateUnrealizedPnl(
              feeMode: FeeModeUtils.convert(positionItemWrap.position.feeMode),
              entryPrice: positionItemWrap.position.holdAv.ifNullOrEmpty("0"),
              indexPrice: indexPrice,
              collateralOfU: collateralOfU,
              positionSize: positionItemWrap.position.holdSize.ifNullOrEmpty("0"),
              feeConfig: positionItemWrap.position.feeConfig!,
              orderWay: OrderWayUtils.convert(positionItemWrap.position.side),
            );

            final threshold = _tradingConfigService.getThresholdByPairId(positionItemWrap.position.pairId);
            final entryPrice = positionItemWrap.position.holdAv.ifNullOrEmpty("0");

            final priceChange = NumberUtils.sub(indexPrice, entryPrice);
            final priceChangeRatio = NumberUtils.divide(priceChange, entryPrice);
            final priceVolatility = NumberUtils.abs(priceChangeRatio);

            final pnl = NumberUtils.compareStringNumbers(priceVolatility, threshold) == CompareResult.greater
                ? unrealizedPnl.pnlWithPBefore
                : unrealizedPnl.pnlWithPClose;
            final roi = NumberUtils.compareStringNumbers(priceVolatility, threshold) == CompareResult.greater
                ? unrealizedPnl.roiWithPBefore
                : unrealizedPnl.roiWithPClose;

            return PositionItemWrap(
              isExecuting: false,
              decimal: _decimalConfigService.queryByPairId(positionItemWrap.position.pairId).priceDecimal.toString(),
              position: positionItemWrap.position,
              roi: roi,
              pnl: pnl,
              indexPrice: indexPrice,
              im: (NumberUtils.isZero(positionItemWrap.position.im)
                  ? "--"
                  : NumberUtils.formatThousandSeparator(
                      positionItemWrap.position.im ?? "--",
                      decimalDigits: NumberUtils.getDecimalPlaces(positionItemWrap.position.im ?? "0"),
                    )),
              positionMmr: "--",
              userEnterPositionParams: UserEnterPositionParams(
                leverage: 0,
                stopLoss: slPrice.ifNullOrEmpty(""),
                takeProfit: tpPrice.ifNullOrEmpty(""),
                tpslType: TpSlType.price,
                addCollateral: "",
                removeCollateral: "",
                targetPositionSize: "",
              ),
              calculatedPositionParams: CalculatedPositionParams(
                tpPnl: tpPnl,
                slPnl: slPnl,
                tpPrice: tpPrice,
                slPrice: slPrice,
                newCollateral: "",
                newLeverage: "",
              ),
            );
          },
        ).toList(),
      ),
    );
  }

  FutureOr<void> _onUpdateTargetPositionSize(UpdateTargetPositionSize event, Emitter<ActivePositionState> emit) {
    final positionItemWrap = state.positions.firstWhereOrNull((element) => element.position.id == event.positionId);
    if (positionItemWrap == null) return null;

    emit(
      state.copyWith(
        positions: state.positions.map((item) {
          if (item.position.id == event.positionId) {
            return item.copyWith(
              userEnterPositionParams:
                  item.userEnterPositionParams.copyWith(targetPositionSize: event.targetPositionSize),
            );
          }
          return item;
        }).toList(),
      ),
    );
  }

  FutureOr<void> _onUpdateTargetPositionSizeByPercentage(
      UpdateTargetPositionSizeByPercentage event, Emitter<ActivePositionState> emit) {
    final positionItemWrap = state.positions.firstWhereOrNull((element) => element.position.id == event.positionId);
    if (positionItemWrap == null) return null;

    final holdSize = positionItemWrap.position.holdSize;
    if (holdSize.isNullOrEmpty()) return null;

    final newTargetPositionSize = NumberUtils.multiply(holdSize!, event.percentage);

    emit(
      state.copyWith(
        positions: state.positions.map((item) {
          if (item.position.id == event.positionId) {
            return item.copyWith(
              userEnterPositionParams: item.userEnterPositionParams.copyWith(targetPositionSize: newTargetPositionSize),
            );
          }
          return item;
        }).toList(),
      ),
    );
  }

  FutureOr<void> _onUpdateCrossEquity(UpdateCrossEquity event, Emitter<ActivePositionState> emit) {
    final currentPositions = List<PositionItemWrap>.from(state.positions);

    final crossEquity = event.crossEquity;

    final result = currentPositions.map((item) {
      final positionItem = item.position;
      final crossEquityItem = crossEquity[positionItem.coinCode];
      if (crossEquityItem == null) return item;

      final crossPrices = crossEquityItem.crossPrices?.firstWhereOrNull((element) => element.id == positionItem.id);

      return item.copyWith(
        positionMmr: crossPrices?.mmr == null ? "--" : "${NumberUtils.multiply(crossPrices?.mmr ?? "0", "100")}%",
        position: item.position.copyWith(liqPrice: crossPrices?.liqPrice),
      );
    }).toList();

    emit(state.copyWith(positions: result));
  }
}
