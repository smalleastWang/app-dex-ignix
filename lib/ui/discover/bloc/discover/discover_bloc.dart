import 'dart:async';
import 'dart:convert';

import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/pool/entities/pair_list_item.dart';
import 'package:iginx/domain/pool/usecase/get_innovation_confirm_alert_use_case.dart';
import 'package:iginx/domain/pool/usecase/set_innovation_confirm_alert_use_case.dart';
import 'package:iginx/domain/public/entities/home_pairs_item.dart';
import 'package:iginx/domain/public/entities/notices_info.dart';
import 'package:iginx/domain/public/usecase/get_home_pairs_use_case.dart';
import 'package:iginx/domain/public/usecase/get_notice_use_case.dart';
import 'package:iginx/domain/user/usecase/get_campaign_conf_use_case.dart';
import 'package:iginx/service/favorite_service.dart';
import 'package:iginx/service/innovation_service.dart';
import 'package:iginx/service/meme_service.dart';
import 'package:iginx/service/new_listing_service.dart';
import 'package:iginx/service/pair_service.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'discover_event.dart';
import 'discover_state.dart';

class DiscoverBloc extends Bloc<DiscoverEvent, DiscoverState> {
  final GetNoticeUseCase _getNoticeUseCase;
  final GetHomePairsUseCase _getHomePairsUseCase;
  final GetInnovationConfirmAlertUseCase _getInnovationConfirmAlertUseCase;
  final SetInnovationConfirmAlertUseCase _setInnovationConfirmAlertUseCase;
  final GetCampaignConfUseCase _getCampaignConfUseCase;
  final PairService _pairService;
  final FavoriteService _favoriteService;
  final NewListingsService _newListingsService;
  final MemeService _memeService;
  final InnovationService _innovationService;
  StreamSubscription<List<PairListItem>>? _pairSubscription;
  StreamSubscription<List<PairListItem>>? _favoriteSubscription;
  StreamSubscription<List<PairListItem>>? _newListingSubscription;
  StreamSubscription<List<PairListItem>>? _memeSubscription;
  StreamSubscription<List<PairListItem>>? _innovationSubscription;

  int _resetNotices = 0;
  int _resetHomePairs = 0;

  bool _hasLoadingNotices = true;

  DiscoverBloc(
    this._getNoticeUseCase,
    this._getHomePairsUseCase,
    this._getInnovationConfirmAlertUseCase,
    this._setInnovationConfirmAlertUseCase,
    this._getCampaignConfUseCase,
    this._pairService,
    this._favoriteService,
    this._newListingsService,
    this._memeService,
    this._innovationService,
  ) : super(const DiscoverState()) {
    on<Initialize>(_onInitialize);
    on<AuthSwitchAmount>(_onAuthSwitchAmount);
    on<HiddenAdv>(_onHiddenAdv);
    on<MergeAdv>(_onMergeAdv);
    on<HiddenTradingCurve>(_onHiddenTradingCurve);
    on<PairsUpdated>(_onPairsUpdated);
    on<FavoritesUpdated>(_onFavoritesUpdated);
    on<NewListingsUpdated>(_onNewListingsUpdated);
    on<MemesUpdated>(_onMemesUpdated);
    on<InnovationsUpdated>(_onInnovationsUpdated);
    on<ReloadAllPairs>(_onReloadAllPairs);
    on<ReloadNewListings>(_onReloadNewListings);
    on<ReloadMemes>(_onReloadMemes);
    on<ReloadInnovations>(_onReloadInnovations);
    on<ReloadPairs>(_onReloadPairs);
    on<SearchTermChanged>(_onSearchTermChanged);
    on<InnovationConfirmAlert>(_onInnovationConfirmAlert);
    on<GetHomePairs>(_onGetHomePairs);
    on<GetNotices>(_onGetNotices);
  }

  Future<void> _onInitialize(Initialize event, Emitter<DiscoverState> emit) async {
    _pairService.initialize();
    _favoriteService.initialize();
    _newListingsService.initialize();
    _memeService.initialize();
    _innovationService.initialize();

    _pairSubscription?.cancel();
    _pairSubscription = _pairService.pairStream.stream.listen((pairs) => add(DiscoverEvent.pairsUpdated(pairs)));

    _favoriteSubscription?.cancel();
    _favoriteSubscription =
        _favoriteService.favoriteStream.stream.listen((pairs) => add(DiscoverEvent.favoritesUpdated(pairs)));

    _newListingSubscription?.cancel();
    _newListingSubscription =
        _newListingsService.newListingStream.stream.listen((pairs) => add(DiscoverEvent.newListingsUpdated(pairs)));

    _memeSubscription?.cancel();
    _memeSubscription = _memeService.memeStream.stream.listen((memes) => add(DiscoverEvent.memesUpdated(memes)));

    _innovationSubscription?.cancel();
    _innovationSubscription = _innovationService.innovationStream.stream
        .listen((innovations) => add(DiscoverEvent.innovationsUpdated(innovations)));

    // if (state.isDuringCompetition()) {
    //   emit(state.copyWith(advs: [1]));
    // }
    //
    // final info = await _getCampaignConfUseCase.call(params: null);
    // info.fold(
    //   (failure) {},
    //   (success) {
    //     List<int> advs = [];
    //     if (state.isDuringCompetition()) advs.add(1);
    //     if (success.isCampaignActive) advs.add(2);
    //     emit(state.copyWith(advs: advs));
    //     add(DiscoverEvent.hiddenAdv(isHidden: state.advs.isEmpty));
    //   },
    // );

    bool isDontShowAgain = await _getInnovationConfirmAlertUseCase.call(params: null);
    emit(state.copyWith(isDontShowAgain: isDontShowAgain));

    add(DiscoverEvent.getHomePairs());
    add(DiscoverEvent.getNotices());
  }

  void _onAuthSwitchAmount(AuthSwitchAmount event, Emitter<DiscoverState> emit) {
    emit(state.copyWith(hasHiddenAmounted: !state.hasHiddenAmounted));
  }

  void _onHiddenAdv(HiddenAdv event, Emitter<DiscoverState> emit) {
    if (event.isHidden != null) {
      emit(state.copyWith(hasHiddenAdv: event.isHidden ?? true));
    } else {
      emit(state.copyWith(hasHiddenAdv: !state.hasHiddenAdv));
    }
  }

  void _onMergeAdv(MergeAdv event, Emitter<DiscoverState> emit) {
    if (event.isMerge != null) {
      emit(state.copyWith(hasMergeAdv: event.isMerge ?? true));
    } else {
      emit(state.copyWith(hasMergeAdv: !state.hasMergeAdv));
    }
  }

  void _onHiddenTradingCurve(HiddenTradingCurve event, Emitter<DiscoverState> emit) {
    emit(state.copyWith(hasTradingCurve: !state.hasTradingCurve));
  }

  Future<void> _onPairsUpdated(PairsUpdated event, Emitter<DiscoverState> emit) async {
    emit(state.copyWith(poolPairs: event.pairs, hasLoadingPairs: false));
  }

  Future<void> _onFavoritesUpdated(FavoritesUpdated event, Emitter<DiscoverState> emit) async {
    emit(state.copyWith(favorites: event.favorites));
  }

  Future<void> _onNewListingsUpdated(NewListingsUpdated event, Emitter<DiscoverState> emit) async {
    final newListings = event.newListings;
    emit(state.copyWith(newListings: newListings, hasLoadingNewListings: false));

    if (!_hasLoadingNotices && (state.notices.items?.listPair?.isEmpty ?? true) == true) {
      List<ListPair> listPairs = newListings.take(3).map((e) {
        ListPairInfo listPairInfo =
            ListPairInfo(pairId: e.pairId, pairName: "${e.baseToken} / ${e.quoteToken}", pairLogo: e.baseTokenLogo);
        return ListPair(
          title: e.baseToken,
          content: jsonEncode(listPairInfo.toJson()),
        );
      }).toList();
      ;
      NoticesItems items = NoticesItems(listPair: listPairs, billboard: state.notices.items?.billboard);
      // NoticesInfo noticesInfo = NoticesInfo(items: items);
      NoticesInfo noticesInfo = state.notices.copyWith(items: items);
      emit(state.copyWith(
        notices: noticesInfo,
        hasHiddenAdv: ((noticesInfo.items?.billboard?.isEmpty ?? true) == true &&
            (noticesInfo.items?.listPair?.isEmpty ?? true) == true),
      ));
    }
  }

  Future<void> _onMemesUpdated(MemesUpdated event, Emitter<DiscoverState> emit) async {
    final memes = event.memes;
    emit(state.copyWith(memes: memes, hasLoadingMemes: false));
  }

  Future<void> _onInnovationsUpdated(InnovationsUpdated event, Emitter<DiscoverState> emit) async {
    final innovations = event.innovations;
    emit(state.copyWith(innovations: innovations, hasLoadingInnovations: false));
  }

  Future<void> _onReloadPairs(ReloadPairs event, Emitter<DiscoverState> emit) async {
    emit(state.copyWith(hasLoadingPairs: true));
    _pairService.reloadAllData();
  }

  Future<void> _onReloadAllPairs(ReloadAllPairs event, Emitter<DiscoverState> emit) async {
    _pairService.reloadAllData();
    // _favoriteService.reloadAllData();
    _newListingsService.reloadAllData();
    _memeService.reloadAllData();
    _innovationService.reloadAllData();
  }

  Future<void> _onReloadNewListings(ReloadNewListings event, Emitter<DiscoverState> emit) async {
    emit(state.copyWith(hasLoadingNewListings: true));
    _newListingsService.reloadAllData();
  }

  Future<void> _onReloadMemes(ReloadMemes event, Emitter<DiscoverState> emit) async {
    emit(state.copyWith(hasLoadingMemes: true));
    _memeService.reloadAllData();
  }

  Future<void> _onReloadInnovations(ReloadInnovations event, Emitter<DiscoverState> emit) async {
    emit(state.copyWith(hasLoadingInnovations: true));
    _innovationService.reloadAllData();
  }

  void _onSearchTermChanged(SearchTermChanged event, Emitter<DiscoverState> emit) {
    _pairService.search(event.searchTerm);
    _favoriteService.search(event.searchTerm);
    _newListingsService.search(event.searchTerm);
    _memeService.search(event.searchTerm);
    _innovationService.search(event.searchTerm);
  }

  Future<void> _onInnovationConfirmAlert(InnovationConfirmAlert event, Emitter<DiscoverState> emit) async {
    _setInnovationConfirmAlertUseCase.call(params: event.isDontShowAgain);
    emit(state.copyWith(isDontShowAgain: event.isDontShowAgain));
  }

  Future<void> _onGetHomePairs(GetHomePairs event, Emitter<DiscoverState> emit) async {
    Either<Failure, List<HomePairsItem>> result = await _getHomePairsUseCase.call(params: null);
    result.fold((failure) {
      if (_resetHomePairs < 3) {
        _resetHomePairs++;
        Future.delayed(Duration(seconds: 5)).then((value) => add(DiscoverEvent.getHomePairs()));
      }
      emit(state.copyWith(hasTradingCurve: true));
    }, (success) {
      _resetHomePairs = 0;
      emit(state.copyWith(homePairs: success, hasTradingCurve: success.isEmpty));
    });
  }

  Future<void> _onGetNotices(GetNotices event, Emitter<DiscoverState> emit) async {
    Either<Failure, NoticesInfo> result = await _getNoticeUseCase.call(params: null);
    result.fold((failure) {
      if (_resetNotices < 3) {
        _resetNotices++;
        Future.delayed(Duration(seconds: 5)).then((value) => add(DiscoverEvent.getNotices()));
      }
      // emit(state.copyWith(message: failure.message));
    }, (success) {
      _resetNotices = 0;
      emit(state.copyWith(
        notices: success,
        hasHiddenAdv:
            ((success.items?.billboard?.isEmpty ?? true) == true && (success.items?.listPair?.isEmpty ?? true) == true),
        // message: success.toString(),
      ));
      Future.delayed(Duration(milliseconds: 100)).then((value) => _hasLoadingNotices = false);
    });
  }

  @override
  Future<void> close() {
    _pairService.search(null);
    _favoriteService.search(null);
    _newListingsService.search(null);
    _memeService.search(null);
    _innovationService.search(null);

    _pairSubscription?.cancel();
    _favoriteSubscription?.cancel();
    _newListingSubscription?.cancel();
    _memeSubscription?.cancel();
    _innovationSubscription?.cancel();

    return super.close();
  }
}
