import 'package:Surf/core/utils/network_utils.dart';
import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/data/shared/sources/config_api_service.dart';
import 'package:Surf/domain/shared/entities/decimal_config_item.dart';
import 'package:Surf/domain/shared/repositories/config_repository.dart';
import 'package:dartz/dartz.dart';

class ConfigRepositoryImpl implements ConfigRepository {
  final ConfigApiService _apiService;

  ConfigRepositoryImpl({required ConfigApiService apiService}) : _apiService = apiService;

  @override
  Future<Either<Failure, List<DecimalConfigItem>>> getDecimalConfig() {
    return executeRequest(() => _apiService.getDecimalConfig());
  }

  @override
  Future<Either<Failure, void>> ping() {
    return executeRequest(() => _apiService.ping());
  }
}
