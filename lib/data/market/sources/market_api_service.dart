import 'package:iginx/data/base/base_response.dart';
import 'package:iginx/domain/market/entities/k_line_item.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'market_api_service.g.dart';

@RestApi()
abstract class MarketApiService {
  factory MarketApiService(Dio dio) = _MarketApiService;

  @GET("/market/kline")
  Future<BaseResponse<List<KLineItem>>> getKLineData({
    @Query("spot_token_key") required String pairId,
    @Query("granularity") required String granularity,
    @Query("limit") required String limit,
  });
}
