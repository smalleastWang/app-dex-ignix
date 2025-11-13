import 'package:iginx/core/constants.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/public/entities/trading_configs.dart';
import 'package:iginx/domain/public/usecase/get_trading_config_use_case.dart';
import 'package:iginx/domain/shared/entities/simple_ticker.dart';
import 'package:iginx/service/global_service.dart';
import 'package:dartz/dartz.dart';

class TradingConfigService {
  final GetTradingConfigUseCase _getTradingConfigUseCase;
  final GlobalService _globalService;

  TradingConfigs? _cache;
  bool _isFetching = false;

  TradingConfigService(this._getTradingConfigUseCase, this._globalService);

  Future<void> initialize() async {
    _globalService.registerHeartbeatObserver<Map<String, SimpleTicker>>(_updateTradingConfigCache);
  }

  _updateTradingConfigCache(Map<String, SimpleTicker> tickers) async {
    if (_cache == null) await _fetchTradingConfig();
  }

  Future<void> _fetchTradingConfig() async {
    if (_isFetching) return;

    _isFetching = true;
    final result = await _getTradingConfigUseCase.call(params: null);

    if (result is Left<Failure, TradingConfigs>) {
      _isFetching = false;
      return;
    }

    final tradingConfigs = (result as Right<Failure, TradingConfigs>).value;
    _cache = tradingConfigs;

    _isFetching = false;
  }

  /// 获取 roi 阈值，如果 roi 大于指定阈值 pnl 使用 p before 计算，否则使用 p close 计算
  /// 返回值为阈值百分比
  String getThresholdByPairId(String? pairId) {
    if (_cache == null) {
      return NumberUtils.multiply(TradeConfigConstants.defaultProfitShareThreshold, "100");
    }
    if (_cache?.isShareProfitActive == false) {
      return NumberUtils.multiply(
          _cache?.shareProfitConfigs?.defaultThreshold ?? TradeConfigConstants.defaultProfitShareThreshold, "100");
    }

    final shareProfitConfigs = _cache?.shareProfitConfigs;
    if (shareProfitConfigs == null ||
        shareProfitConfigs.pairConfigs == null ||
        shareProfitConfigs.pairConfigs!.isEmpty) {
      return NumberUtils.multiply(
          _cache?.shareProfitConfigs?.defaultThreshold ?? TradeConfigConstants.defaultProfitShareThreshold, "100");
    }

    final pairConfigs = shareProfitConfigs.pairConfigs!;
    for (var pairConfig in pairConfigs) {
      if (pairConfig.pairId.toString() == pairId) {
        return NumberUtils.multiply(pairConfig.threshold ?? TradeConfigConstants.defaultProfitShareThreshold, "100");
      }
    }

    return NumberUtils.multiply(
        _cache?.shareProfitConfigs?.defaultThreshold ?? TradeConfigConstants.defaultProfitShareThreshold, "100");
  }

  bool hasTradingConfigCache() {
    return _cache != null;
  }

  Future<void> refresh() async {
    _cache = null;
    await _fetchTradingConfig();
  }
}
