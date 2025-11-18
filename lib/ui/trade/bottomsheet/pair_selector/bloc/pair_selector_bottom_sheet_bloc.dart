import 'dart:async';

import 'package:ignix/domain/pool/entities/pair_list_item.dart';
import 'package:ignix/service/pair_service.dart';
import 'package:ignix/ui/trade/bottomsheet/pair_selector/bloc/pair_selector_bottom_sheet_event.dart';
import 'package:ignix/ui/trade/bottomsheet/pair_selector/bloc/pair_selector_bottom_sheet_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PairSelectorBottomSheetBloc extends Bloc<PairSelectorBottomSheetEvent, PairSelectorBottomSheetState> {
  final PairService _pairService;
  StreamSubscription<List<PairListItem>>? _pairSubscription;
  String _searchTerm = '';

  PairSelectorBottomSheetBloc(this._pairService) : super(PairSelectorBottomSheetState.initialize()) {
    on<Initialized>(_onInitialized);
    on<PairsUpdated>(_onPairsUpdated);
    on<SearchTermChanged>(_onSearchTermChanged);
  }

  Future<void> _onInitialized(Initialized event, Emitter<PairSelectorBottomSheetState> emit) async {
    emit(PairSelectorBottomSheetState.loaded(
      pairs: _filterPairs(_pairService.getCache(), _searchTerm),
      searchTerm: _searchTerm,
    ));

    _pairSubscription?.cancel();
    _pairSubscription = _pairService.pairStream.stream.listen(
      (pairs) => add(PairSelectorBottomSheetEvent.pairsUpdated(pairs)),
    );
  }

  void _onPairsUpdated(PairsUpdated event, Emitter<PairSelectorBottomSheetState> emit) {
    emit(PairSelectorBottomSheetState.loaded(
      pairs: _filterPairs(event.pairs, _searchTerm),
      searchTerm: _searchTerm,
    ));
  }

  void _onSearchTermChanged(SearchTermChanged event, Emitter<PairSelectorBottomSheetState> emit) {
    _searchTerm = event.searchTerm;
    if (state is! Loaded) return;

    emit(PairSelectorBottomSheetState.loaded(
      pairs: _filterPairs((state as Loaded).pairs, _searchTerm),
      searchTerm: _searchTerm,
    ));
  }

  List<PairListItem> _filterPairs(List<PairListItem> pairs, String searchTerm) {
    if (searchTerm.isEmpty) {
      return pairs;
    }

    final term = searchTerm.toLowerCase();
    return pairs.where((pair) {
      final baseTokenName = (pair.baseTokenName ?? '').toLowerCase();
      final baseToken = (pair.baseToken ?? '').toLowerCase();
      final quoteToken = (pair.quoteToken ?? '').toLowerCase();
      return baseTokenName.contains(term) || baseToken.contains(term) || quoteToken.contains(term);
    }).toList();
  }

  @override
  Future<void> close() {
    _pairSubscription?.cancel();
    return super.close();
  }
}
