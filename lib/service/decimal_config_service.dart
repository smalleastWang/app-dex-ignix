import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/shared/entities/decimal_config_item.dart';
import 'package:ignix/domain/shared/entities/simple_ticker.dart';
import 'package:ignix/domain/shared/usecase/get_decimal_config_use_case.dart';
import 'package:ignix/service/global_service.dart';
import 'package:dartz/dartz.dart';

class DecimalConfigService {
  final GetDecimalConfigUseCase _getDecimalConfigUseCase;
  final GlobalService _globalService;

  final Map<String, DecimalConfigItem> _cache = {};
  bool _isFetching = false;

  DecimalConfigService(this._getDecimalConfigUseCase, this._globalService);

  Future<void> initialize() async {
    _globalService.registerHeartbeatObserver<Map<String, SimpleTicker>>(_updateDecimalConfigCache);
  }

  _updateDecimalConfigCache(Map<String, SimpleTicker> tickers) async {
    if (_cache.isEmpty) await _fetchDecimalConfig();
  }

  Future<void> _fetchDecimalConfig() async {
    if (_isFetching) return;

    _isFetching = true;
    final result = await _getDecimalConfigUseCase.call(params: null);

    if (result is Left<Failure, List<DecimalConfigItem>>) {
      _isFetching = false;
      return;
    }

    final decimalConfigList = (result as Right<Failure, List<DecimalConfigItem>>).value;
    for (DecimalConfigItem item in decimalConfigList) {
      final coinCode = item.coinCode;
      if (coinCode == null) continue;
      _cache[coinCode] = item;
    }

    _isFetching = false;
  }

  DecimalConfigItem queryByPairId(String? pairId) {
    if (_cache.isEmpty || pairId == null || pairId.isEmpty) return DecimalConfigItem.defaultConfig();
    return _cache[pairId] ?? DecimalConfigItem.defaultConfig();
  }

  bool hasDecimalConfigCache() {
    return _cache.isNotEmpty;
  }

  Future<void> reloadAllData({bool isForce = false}) async {
    if (isForce) {
      _isFetching = false;
    }
    _cache.clear();
    await _fetchDecimalConfig();
  }
}
