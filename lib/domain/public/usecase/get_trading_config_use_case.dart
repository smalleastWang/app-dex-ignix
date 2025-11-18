import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/public/entities/trading_configs.dart';
import 'package:ignix/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class GetTradingConfigUseCase implements UseCase<Either<Failure, TradingConfigs>, void> {
  final PublicRepository repository;

  GetTradingConfigUseCase(this.repository);

  @override
  FutureOr<Either<Failure, TradingConfigs>> call({required void params}) async => await repository.getTradingConfigs();
}
