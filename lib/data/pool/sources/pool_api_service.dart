import 'package:ignix/data/base/base_response.dart';
import 'package:ignix/domain/pool/entities/collateral_list_item.dart';
import 'package:ignix/domain/pool/entities/pair_config.dart';
import 'package:ignix/domain/pool/entities/pair_list_item.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'pool_api_service.g.dart';

@RestApi()
abstract class PoolApiService {
  factory PoolApiService(Dio dio) = _PoolApiService;

  @GET("/pool/pair/list")
  Future<BaseResponse<List<PairListItem>>> getPairListEx();

  @POST("/pool/pair/list/search/click")
  Future<BaseResponse<void>> clickSearchOfPair({@Body() required Map<String, dynamic> params});

  @GET("/pool/pair/config")
  Future<BaseResponse<PairConfig>> getPairConfig(@Query("pair_id") String pairId);

  @GET("/pool/collateral/list")
  Future<BaseResponse<List<CollateralListItem>>> getCollateralList(@Query("pair_id") String pairId);

  /// 成交排行
  /// @param pairType   0:默认交易对列表，1:热门搜索列表  // pair_type=0,pair_tag: 2
  /// @param pair_tag   1 meme, 2 (2，3....n 待定,后续如果有添加新的标签使用）
  /// @return
  @GET("/pool/pair/list")
  Future<BaseResponse<List<PairListItem>>> getPairList({
    @Query("pair_type") int? pairType,
    @Query("pair_tag") int? pairTag,
  });
}
