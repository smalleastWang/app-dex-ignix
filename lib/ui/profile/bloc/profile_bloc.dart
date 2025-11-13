import 'dart:async';

import 'package:iginx/calculator/unrealized_pnl.dart';
import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/fee_mode_utils.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/core/utils/order_way_utils.dart';
import 'package:iginx/domain/pool/entities/pair_list_item.dart';
import 'package:iginx/domain/user/entities/position_item.dart';
import 'package:iginx/service/account_position_service.dart';
import 'package:iginx/service/pair_service.dart';
import 'package:iginx/service/trading_config_service.dart';
import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final AccountPositionService _accountPositionService;
  final PairService _pairService;
  final TradingConfigService _tradingConfigService;

  StreamSubscription<List<PositionItem>>? _positionsStream;
  StreamSubscription<List<PairListItem>>? _pairsStream;

  ProfileBloc(
    this._accountPositionService,
    this._pairService,
    this._tradingConfigService,
  ) : super(const ProfileState()) {
    on<AuthSwitchAmount>(_onAuthSwitchAmount);
    on<Initialize>(_onInitialize);
    on<ReloadAccountPositions>(_onReloadAccountPositions);
    on<UpdateAccountPositions>(_onUpdateAccountPositions);
  }

  @override
  Future<void> close() async {
    _positionsStream?.cancel();
    _pairsStream?.cancel();
    return super.close();
  }

  Future<void> _onInitialize(Initialize event, Emitter<ProfileState> emit) async {
    _positionsStream?.cancel();
    _positionsStream = _accountPositionService.getPositionsStream().listen((items) {
      add(ProfileEvent.updateAccountPositions(
          items: items.map(
        (positionItem) {
          return PositionItemWrap(
            position: positionItem,
            roi: "--",
            pnl: "--",
          );
        },
      ).toList()));
    });

    _pairsStream?.cancel();
    _pairsStream = _pairService.getPairStream().listen((pairs) {
      add(ProfileEvent.updateAccountPositions(
          items: state.positionsList.map((positionItem) {
        final indexPrice =
            pairs.singleWhereOrNull((pair) => pair.pairId == positionItem.position.pairId)?.price.ifNullOrEmpty("0") ??
                "0";
        final collateralPrice = pairs
                .singleWhereOrNull((pair) => pair.pairId == positionItem.position.coinCode)
                ?.price
                .ifNullOrEmpty("1") ??
            "1";
        final collateralOfU = NumberUtils.multiply(
            NumberUtils.sub(
              positionItem.position.im.ifNullOrEmpty("0"),
              positionItem.position.accFundingFee.ifNullOrEmpty("0"),
            ),
            collateralPrice);

        final unrealizedPnl = UnrealizedPnl.calculateUnrealizedPnl(
          feeMode: FeeModeUtils.convert(positionItem.position.feeMode),
          entryPrice: positionItem.position.holdAv.ifNullOrEmpty("0"),
          indexPrice: indexPrice,
          collateralOfU: collateralOfU,
          positionSize: positionItem.position.holdSize.ifNullOrEmpty("0"),
          feeConfig: positionItem.position.feeConfig!,
          orderWay: OrderWayUtils.convert(positionItem.position.side),
        );

        final threshold = _tradingConfigService.getThresholdByPairId(positionItem.position.pairId);
        final entryPrice = positionItem.position.holdAv.ifNullOrEmpty("0");

        final priceChange = NumberUtils.sub(indexPrice, entryPrice);
        final priceChangeRatio = NumberUtils.divide(priceChange, entryPrice);
        final priceVolatility = NumberUtils.abs(priceChangeRatio);

        final pnl = NumberUtils.compareStringNumbers(priceVolatility, threshold) == CompareResult.greater
            ? unrealizedPnl.pnlWithPBefore
            : unrealizedPnl.pnlWithPClose;
        final roi = NumberUtils.compareStringNumbers(priceVolatility, threshold) == CompareResult.greater
            ? unrealizedPnl.roiWithPBefore
            : unrealizedPnl.roiWithPClose;

        return positionItem.copyWith(roi: roi, pnl: pnl);
      }).toList()));
    });

    await _accountPositionService.forceRefresh();
  }

  Future<void> _onReloadAccountPositions(ReloadAccountPositions event, Emitter<ProfileState> emit) async {
    await _accountPositionService.forceRefresh();
  }

  Future<void> _onAuthSwitchAmount(AuthSwitchAmount event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(hasHiddenAmounted: !state.hasHiddenAmounted));
  }

  Future<void> _onUpdateAccountPositions(UpdateAccountPositions event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(positionsList: event.items));
  }
}
