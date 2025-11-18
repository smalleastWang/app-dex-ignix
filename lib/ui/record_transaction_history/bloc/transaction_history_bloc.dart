import 'package:ignix/core/utils/transaction_type_utils.dart';
import 'package:ignix/data/base/page_params.dart';
import 'package:ignix/domain/user/usecase/get_transaction_history_use_case.dart';
import 'package:ignix/ui/record_transaction_history/bloc/transaction_history_event.dart';
import 'package:ignix/ui/record_transaction_history/bloc/transaction_history_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TransactionHistoryBloc extends Bloc<TransactionHistoryEvent, TransactionHistoryState> {
  final GetTransactionHistoryUseCase _getTransactionHistoryUseCase;

  TransactionHistoryBloc(
    this._getTransactionHistoryUseCase,
  ) : super(const TransactionHistoryState()) {
    on<LoadInitial>(_onLoadInitial);
    on<LoadMore>(_onLoadMore);
    on<Refresh>(_onRefresh);
  }

  void _onLoadInitial(LoadInitial event, Emitter<TransactionHistoryState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getTransactionHistoryUseCase.call(params: const PageParams(pageNumber: 1, pageSize: 20));

    result.fold(
      (failure) => emit(state.copyWith(
        isLoading: false,
        errorMessage: failure.message,
      )),
      (response) => emit(state.copyWith(
        isLoading: false,
        items: response.data
                ?.where((e) => TransactionTypeUtils.isValid(e.action))
                .map((e) => TransactionHistoryItemState(item: e))
                .toList() ??
            [].cast<TransactionHistoryItemState>(),
        hasReachedMax: (response.data?.length ?? 0) < (response.pageSize ?? 20),
        currentPage: 1,
      )),
    );
  }

  void _onLoadMore(LoadMore event, Emitter<TransactionHistoryState> emit) async {
    if (state.hasReachedMax || state.isLoadingMore) return;

    emit(state.copyWith(isLoadingMore: true));

    final nextPage = state.currentPage + 1;
    final result = await _getTransactionHistoryUseCase.call(params: PageParams(pageNumber: nextPage, pageSize: 20));

    result.fold(
      (failure) => emit(state.copyWith(
        isLoadingMore: false,
        errorMessage: failure.message,
      )),
      (response) {
        final newItems = [
          ...state.items,
          ...response.data?.map((e) => TransactionHistoryItemState(item: e)) ?? [].cast<TransactionHistoryItemState>()
        ].toList();
        emit(state.copyWith(
          isLoadingMore: false,
          items: newItems,
          hasReachedMax: (response.data?.length ?? 0) < (response.pageSize ?? 20),
          currentPage: nextPage,
        ));
      },
    );
  }

  void _onRefresh(Refresh event, Emitter<TransactionHistoryState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getTransactionHistoryUseCase.call(params: const PageParams(pageNumber: 1, pageSize: 20));

    result.fold(
      (failure) => emit(state.copyWith(
        isLoading: false,
        errorMessage: failure.message,
      )),
      (response) => emit(state.copyWith(
        isLoading: false,
        items: response.data?.map((e) => TransactionHistoryItemState(item: e)).toList() ??
            [].cast<TransactionHistoryItemState>(),
        hasReachedMax: (response.data?.length ?? 0) < (response.pageSize ?? 20),
        currentPage: 1,
      )),
    );
  }
}
