import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/public/entities/trading_configs.dart';
import 'package:iginx/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class GetTradingConfigUseCase implements UseCase<Either<Failure, TradingConfigs>, void> {
  final PublicRepository repository;

  GetTradingConfigUseCase(this.repository);

  @override
  FutureOr<Either<Failure, TradingConfigs>> call({required void params}) async => await repository.getTradingConfigs();
}
