import 'dart:async';

import 'package:iginx/domain/transfer/entities/public_coin_item.dart';
import 'package:iginx/domain/transfer/req/transfer_action_type.dart';
import 'package:iginx/domain/transfer/usecase/get_public_coin_list_use_case.dart';

class CoinService {
  final GetPublicCoinListUseCase _getPublicCoinListUseCase;

  final StreamController<List<PublicCoinItem>> _stream = StreamController<List<PublicCoinItem>>.broadcast();

  Stream<List<PublicCoinItem>> getCoinStream() => _stream.stream;

  final List<PublicCoinItem> _cache = [];

  CoinService(this._getPublicCoinListUseCase);

  Future<void> initialize() async {
    await _fetchPositionListAndPublish();
  }

  Future<void> _fetchPositionListAndPublish() async {
    final pairListResp = await _getPublicCoinListUseCase.call(params: TransferActionType.deposit);
    pairListResp.fold(
      (failure) {},
      (success) {
        _cache.clear();
        _cache.addAll(success);
        _stream.add(getCoins());
      },
    );
  }

  List<PublicCoinItem> getCoins() => List<PublicCoinItem>.from(_cache);

  List<PublicCoinItem> getCoinsByCode(String coinCode) => _cache.where((item) => item.coinCode == coinCode).toList();

  PublicCoinItem? getCoinByCode(String coinCode) =>
      _cache.where((item) => item.coinCode == coinCode).toList().firstOrNull;

  Future<void> forceRefresh() async => await _fetchPositionListAndPublish();
}
