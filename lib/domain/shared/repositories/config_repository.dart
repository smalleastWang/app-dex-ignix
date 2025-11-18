import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/shared/entities/decimal_config_item.dart';
import 'package:dartz/dartz.dart';

abstract class ConfigRepository {
  Future<Either<Failure, List<DecimalConfigItem>>> getDecimalConfig();

  Future<Either<Failure, void>> ping();
}
