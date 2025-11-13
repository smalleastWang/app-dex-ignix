import 'package:iginx/core/utils/position_history_type_utils.dart';
import 'package:iginx/data/base/page_params.dart';
import 'package:iginx/domain/user/entities/position_history_item.dart';
import 'package:iginx/domain/user/usecase/get_position_history_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'position_history_event.dart';
import 'position_history_state.dart';

class PositionHistoryBloc extends Bloc<PositionHistoryEvent, PositionHistoryState> {
  final GetPositionHistoryUseCase _getPositionHistoryUseCase;

  PositionHistoryBloc(this._getPositionHistoryUseCase) : super(const PositionHistoryState()) {
    on<LoadInitial>(_onLoadInitial);
    on<LoadMore>(_onLoadMore);
    on<Refresh>(_onRefresh);
  }

  void _onLoadInitial(LoadInitial event, Emitter<PositionHistoryState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getPositionHistoryUseCase.call(params: const PageParams(pageNumber: 1, pageSize: 20));

    result.fold(
      (failure) => emit(
        state.copyWith(
          isLoading: false,
          errorMessage: failure.message,
        ),
      ),
      (response) => emit(
        state.copyWith(
          isLoading: false,
          items: response.data?.where((e) => PositionHistoryTypeUtils.isValid(e.status)).toList() ?? [],
          hasReachedMax: (response.data?.length ?? 0) < (response.pageSize ?? 20),
          currentPage: 1,
        ),
      ),
    );
  }

  void _onLoadMore(LoadMore event, Emitter<PositionHistoryState> emit) async {
    if (state.hasReachedMax || state.isLoadingMore) return;

    emit(state.copyWith(isLoadingMore: true));

    final nextPage = state.currentPage + 1;
    final result = await _getPositionHistoryUseCase.call(params: PageParams(pageNumber: nextPage, pageSize: 20));

    result.fold(
      (failure) => emit(state.copyWith(
        isLoadingMore: false,
        errorMessage: failure.message,
      )),
      (response) {
        final newItems = [
          ...state.items,
          ...(response.data?.where((e) => PositionHistoryTypeUtils.isValid(e.status)).toList() ?? [])
        ].cast<PositionHistoryItem>();
        emit(
          state.copyWith(
            isLoadingMore: false,
            items: newItems,
            hasReachedMax: (response.data?.length ?? 0) < (response.pageSize ?? 20),
            currentPage: nextPage,
          ),
        );
      },
    );
  }

  void _onRefresh(Refresh event, Emitter<PositionHistoryState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _getPositionHistoryUseCase.call(params: const PageParams(pageNumber: 1, pageSize: 20));

    result.fold(
      (failure) => emit(state.copyWith(
        isLoading: false,
        errorMessage: failure.message,
      )),
      (response) => emit(state.copyWith(
        isLoading: false,
        items: response.data?.where((e) => PositionHistoryTypeUtils.isValid(e.status)).toList() ?? [],
        hasReachedMax: (response.data?.length ?? 0) < (response.pageSize ?? 20),
        currentPage: 1,
      )),
    );
  }
}
