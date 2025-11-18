import 'package:ignix/core/utils/network_utils.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/data/market/sources/market_api_service.dart';
import 'package:ignix/domain/market/entities/k_line_item.dart';
import 'package:ignix/domain/market/repositories/market_repository.dart';
import 'package:dartz/dartz.dart';

class MarketRepositoryImpl implements MarketRepository {
  final MarketApiService _apiService;

  MarketRepositoryImpl({
    required MarketApiService apiService,
  }) : _apiService = apiService;

  @override
  Future<Either<Failure, List<KLineItem>>> getKLineData({
    required String pairId,
    required String granularity,
  }) {
    return executeRequest(() => _apiService.getKLineData(
          pairId: pairId,
          granularity: granularity,
          limit: "200",
        ));
  }
}
