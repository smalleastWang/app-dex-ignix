import 'dart:async';

import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/domain/pool/usecase/profile_search_history_delete_use_case.dart';
import 'package:iginx/domain/pool/usecase/profile_search_history_get_use_case.dart';
import 'package:iginx/domain/pool/usecase/profile_search_history_save_use_case.dart';
import 'package:iginx/domain/transfer/entities/public_coin_item.dart';
import 'package:iginx/domain/transfer/req/transfer_action_type.dart';
import 'package:iginx/domain/user/entities/user_assets.dart';
import 'package:iginx/service/coin_service.dart';
import 'package:iginx/ui/profile_search/bloc/profile_search_event.dart';
import 'package:iginx/ui/profile_search/bloc/profile_search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileSearchBloc extends Bloc<ProfileSearchEvent, ProfileSearchState> {
  final ProfileSearchHistorySaveUseCase _profileSearchHistorySaveUseCase;
  final ProfileSearchHistoryDeleteUseCase _profileSearchHistoryDeleteUseCase;
  final ProfileSearchHistoryGetUseCase _profileSearchHistoryGetUseCase;

  final CoinService _coinService;
  StreamSubscription<List<PublicCoinItem>>? _coinStream;

  String? key;
  bool isNull = true;

  ProfileSearchBloc(
    this._profileSearchHistorySaveUseCase,
    this._profileSearchHistoryDeleteUseCase,
    this._profileSearchHistoryGetUseCase,
  )   : _coinService = getIt<CoinService>()..initialize(),
        super(const ProfileSearchState()) {
    on<Initialize>(_onInitialize);
    on<UpdateUserAssets>(_onUpdateUserAssets);
    on<UploadList>(_onUploadList);
    on<EditStatus>(_onEditStatus);
    on<Search>(_onSearch);
    on<LoadHistory>(_onLoadHistory);
    on<DeleteHistory>(_onDeleteHistory);
  }

  @override
  Future<void> close() {
    _coinStream?.cancel();
    return super.close();
  }

  Future<void> _onInitialize(Initialize event, Emitter<ProfileSearchState> emit) async {
    emit(state.copyWith(type: event.type, userAssets: event.userAssets?.list ?? []));

    if (event.type == TransferActionType.deposit) {
      final coinItem = _coinService.getCoins();
      if (coinItem.isEmpty) {
        _coinStream?.cancel();
        _coinStream = _coinService.getCoinStream().listen((list) => add(ProfileSearchEvent.uploadList(list)));
      } else {
        emit(state.copyWith(trending: coinItem));
      }
    }

    List<String> historys = await _profileSearchHistoryGetUseCase.call(params: null);
    emit(state.copyWith(historys: historys));
  }

  void _onUploadList(UploadList event, Emitter<ProfileSearchState> emit) {
    emit(state.copyWith(trending: event.list));
  }

  void _onUpdateUserAssets(UpdateUserAssets event, Emitter<ProfileSearchState> emit) {
    emit(state.copyWith(userAssets: event.userAssets?.list ?? []));
  }

  void _onEditStatus(EditStatus event, Emitter<ProfileSearchState> emit) {
    if (state.type == TransferActionType.deposit) {
      if (!event.hasEdit && isNull) {
        emit(state.copyWith(hasEdit: false));
      }
    } else {
      if (!event.hasEdit && isNull) {
        emit(state.copyWith(hasEdit: false));
      }
    }

    if (key != null && key!.isNotEmpty) {
      _profileSearchHistorySaveUseCase.call(params: key!);
      add(LoadHistory());
    }
  }

  void _onSearch(Search event, Emitter<ProfileSearchState> emit) async {
    if (state.type == TransferActionType.deposit) {
      List<PublicCoinItem> results = [];
      if (event.key.isNotEmpty) {
        final key = event.key.toLowerCase();
        results = state.trending
            .where((item) =>
                item.tokenName?.toLowerCase().contains(key) == true ||
                item.coinCode?.toLowerCase().contains(key) == true ||
                item.chainName?.toLowerCase().contains(key) == true)
            .toList();
        this.key = event.key;
        emit(state.copyWith(hasEdit: true));
      } else {
        key = null;
        results = state.trending;
      }

      isNull = event.key.isEmpty;
      emit(state.copyWith(resultsOfTrending: results));
    } else {
      List<UserAssetsItem> results = [];
      if (event.key.isNotEmpty) {
        final key = event.key.toLowerCase();
        results = state.userAssets
            .where((item) =>
                item.coinName?.toLowerCase().contains(key) == true ||
                item.coinCode?.toLowerCase().contains(key) == true ||
                item.coinAddress?.toLowerCase().contains(key) == true)
            .toList();

        this.key = event.key;
        emit(state.copyWith(hasEdit: true));
      } else {
        key = null;
        results = state.userAssets;
      }

      isNull = event.key.isEmpty;
      emit(state.copyWith(resultsOfUserAssets: results));
    }
  }

  void _onLoadHistory(LoadHistory event, Emitter<ProfileSearchState> emit) async {
    List<String> historys = await _profileSearchHistoryGetUseCase.call(params: null);
    emit(state.copyWith(historys: historys));
  }

  void _onDeleteHistory(DeleteHistory event, Emitter<ProfileSearchState> emit) async {
    await _profileSearchHistoryDeleteUseCase.call(params: null);
    emit(state.copyWith(historys: []));
  }
}
