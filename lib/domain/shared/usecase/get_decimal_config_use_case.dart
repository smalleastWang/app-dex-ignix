import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/shared/entities/decimal_config_item.dart';
import 'package:ignix/domain/shared/repositories/config_repository.dart';
import 'package:dartz/dartz.dart';

class GetDecimalConfigUseCase extends UseCase<Either<Failure, List<DecimalConfigItem>>, void> {
  final ConfigRepository _repository;

  GetDecimalConfigUseCase(this._repository);

  @override
  FutureOr<Either<Failure, List<DecimalConfigItem>>> call({required void params}) {
    return _repository.getDecimalConfig();
  }
}
