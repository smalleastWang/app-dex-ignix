import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/public/entities/public_daily_status_item.dart';
import 'package:ignix/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class GetDailyStatusUseCase implements UseCase<Either<Failure, PublicDailyStatus>, void> {
  final PublicRepository repository;

  GetDailyStatusUseCase(this.repository);

  @override
  FutureOr<Either<Failure, PublicDailyStatus>> call({required void params}) async =>
      await repository.getPublicDailyStatus();
}
