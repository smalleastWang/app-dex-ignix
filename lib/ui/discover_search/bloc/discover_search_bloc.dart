import 'dart:async';

import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/domain/pool/entities/pair_list_item.dart';
import 'package:iginx/domain/pool/usecase/click_search_pair_use_case.dart';
import 'package:iginx/domain/pool/usecase/discover_search_history_delete_use_case.dart';
import 'package:iginx/domain/pool/usecase/discover_search_history_get_use_case.dart';
import 'package:iginx/domain/pool/usecase/discover_search_history_save_use_case.dart';
import 'package:iginx/service/pair_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'discover_search_event.dart';
import 'discover_search_state.dart';

class DiscoverSearchBloc extends Bloc<DiscoverSearchEvent, DiscoverSearchState> {
  final DiscoverSearchHistorySaveUseCase _discoverSearchHistorySaveUseCase;
  final DiscoverSearchHistoryDeleteUseCase _discoverSearchHistoryDeleteUseCase;
  final DiscoverSearchHistoryGetUseCase _discoverSearchHistoryGetUseCase;
  final ClickSearchPairUseCase _clickSearchPairUseCase;

  final PairService _pairService;
  StreamSubscription<List<PairListItem>>? _pairSubscription;

  String? key;
  bool isNull = true;

  DiscoverSearchBloc(
    this._discoverSearchHistorySaveUseCase,
    this._discoverSearchHistoryDeleteUseCase,
    this._discoverSearchHistoryGetUseCase,
    this._clickSearchPairUseCase,
  )   : _pairService = getIt<PairService>(),
        super(const DiscoverSearchState()) {
    on<EditStatus>(_onEditStatus);
    on<Search>(_onSearch);
    on<PopularsUpdated>(_onPopularsUpdated);
    on<LoadHistory>(_onLoadHistory);
    on<DeleteHistory>(_onDeleteHistory);

    add(LoadHistory());
    _pairService.initialize();
    _pairSubscription?.cancel();
    _pairSubscription =
        _pairService.pairStream.stream.listen((pairs) => add(DiscoverSearchEvent.popularsUpdated(pairs)));
  }

  void _onEditStatus(EditStatus event, Emitter<DiscoverSearchState> emit) {
    if (!event.hasEdit && isNull) {
      emit(state.copyWith(hasEdit: false));
      add(LoadHistory());
    }

    if (key != null && key!.isNotEmpty) {
      _discoverSearchHistorySaveUseCase.call(params: key!);
      _clickSearchPairUseCase.call(params: key!);
    }
  }

  void _onSearch(Search event, Emitter<DiscoverSearchState> emit) async {
    if (event.key.isNotEmpty) {
      key = event.key;
      emit(state.copyWith(hasEdit: true));
    } else {
      key = null;
    }

    _pairService.search(key);
    isNull = event.key.isEmpty;
  }

  void _onPopularsUpdated(PopularsUpdated event, Emitter<DiscoverSearchState> emit) async {
    // List<PairListItem> populars = await _discoverSearchPopularUseCase.call(params: null);
    // emit(state.copyWith(populars: populars));
    final populars = event.pairs;
    emit(state.copyWith(populars: populars));
  }

  void _onLoadHistory(LoadHistory event, Emitter<DiscoverSearchState> emit) async {
    List<String> historys = await _discoverSearchHistoryGetUseCase.call(params: null);
    emit(state.copyWith(historys: historys));
  }

  void _onDeleteHistory(DeleteHistory event, Emitter<DiscoverSearchState> emit) async {
    await _discoverSearchHistoryDeleteUseCase.call(params: null);
    emit(state.copyWith(historys: []));
  }

  @override
  Future<void> close() {
    _pairService.search(null);
    _pairSubscription?.cancel();
    return super.close();
  }
}
