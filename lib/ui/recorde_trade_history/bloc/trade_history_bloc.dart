import 'package:ignix/data/base/page_params.dart';
import 'package:ignix/domain/user/entities/trade_history_item.dart';
import 'package:ignix/domain/user/usecase/get_trade_history_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'trade_history_event.dart';
import 'trade_history_state.dart';

class TradeHistoryBloc extends Bloc<TradeHistoryEvent, TradeHistoryState> {
  final GetTradeHistoryUseCase _getTradeHistoryUseCase;

  TradeHistoryBloc(this._getTradeHistoryUseCase) : super(const TradeHistoryState()) {
    on<LoadInitial>(_onLoadInitial);
    on<LoadMore>(_onLoadMore);
    on<Refresh>(_onRefresh);
  }

  void _onLoadInitial(LoadInitial event, Emitter<TradeHistoryState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getTradeHistoryUseCase.call(params: const PageParams(pageNumber: 1, pageSize: 20));

    result.fold(
      (failure) => emit(state.copyWith(
        isLoading: false,
        errorMessage: failure.message,
      )),
      (response) => emit(state.copyWith(
        isLoading: false,
        items: response.data ?? [],
        hasReachedMax: (response.data?.length ?? 0) < (response.pageSize ?? 20),
        currentPage: 1,
      )),
    );
  }

  void _onLoadMore(LoadMore event, Emitter<TradeHistoryState> emit) async {
    if (state.hasReachedMax || state.isLoadingMore) return;

    emit(state.copyWith(isLoadingMore: true));

    final nextPage = state.currentPage + 1;
    final result = await _getTradeHistoryUseCase.call(params: PageParams(pageNumber: nextPage, pageSize: 20));

    result.fold(
      (failure) => emit(state.copyWith(
        isLoadingMore: false,
        errorMessage: failure.message,
      )),
      (response) {
        final newItems = [...state.items, ...(response.data ?? [])].cast<TradeHistoryItem>();
        emit(state.copyWith(
          isLoadingMore: false,
          items: newItems,
          hasReachedMax: (response.data?.length ?? 0) < (response.pageSize ?? 20),
          currentPage: nextPage,
        ));
      },
    );
  }

  void _onRefresh(Refresh event, Emitter<TradeHistoryState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getTradeHistoryUseCase.call(params: const PageParams(pageNumber: 1, pageSize: 20));

    result.fold(
      (failure) => emit(state.copyWith(
        isLoading: false,
        errorMessage: failure.message,
      )),
      (response) => emit(state.copyWith(
        isLoading: false,
        items: response.data ?? [],
        hasReachedMax: (response.data?.length ?? 0) < (response.pageSize ?? 20),
        currentPage: 1,
      )),
    );
  }
}
