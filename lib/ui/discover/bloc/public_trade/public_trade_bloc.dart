import 'dart:async';

import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/domain/public/entities/public_trade_item.dart';
import 'package:ignix/service/public_trade_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'public_trade_event.dart';
import 'public_trade_state.dart';

class PublicTradeBloc extends Bloc<PublicTradeEvent, PublicTradeState> {
  final PublicTradeService _publicTradeService;
  StreamSubscription<List<PublicTradeItem>>? _tradeSubscription;

  PublicTradeBloc(
  )   : _publicTradeService = getIt<PublicTradeService>(),
        super(const PublicTradeState()) {
    on<Initialize>(_onInitialize);

    on<PublicTradeUpdated>(_onPublicTradeUpdated);
    on<ReloadPublicTrade>(_onReloadPublicTrade);
  }

  Future<void> _onInitialize(Initialize event, Emitter<PublicTradeState> emit) async {
    _tradeSubscription?.cancel();
    _tradeSubscription = _publicTradeService.tradeStream.stream.listen((trads) => add(PublicTradeUpdated(trads)));

    add(PublicTradeEvent.reloadPublicTrade());
  }

  Future<void> _onPublicTradeUpdated(PublicTradeUpdated event, Emitter<PublicTradeState> emit) async {
    final trades = event.trades;
    emit(state.copyWith(publicTrades: trades, hasLoadingPublicTrades: false));
  }

  Future<void> _onReloadPublicTrade(ReloadPublicTrade event, Emitter<PublicTradeState> emit) async {
    emit(state.copyWith(hasLoadingPublicTrades: true));
    _publicTradeService.reloadAllData();
  }

  @override
  Future<void> close() {
    _tradeSubscription?.cancel();
    return super.close();
  }
}
