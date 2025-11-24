import 'package:ignix/data/base/base_response.dart';
import 'package:ignix/domain/shared/entities/decimal_config_item.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

part 'config_api_service.g.dart';

@RestApi()
abstract class ConfigApiService {
  factory ConfigApiService(Dio dio) = _ConfigApiService;

  @GET("/market/pair/decimal/config")
  Future<BaseResponse<List<DecimalConfigItem>>> getDecimalConfig();

  @GET("/ping")
  Future<HttpResponse<void>> ping();
}
