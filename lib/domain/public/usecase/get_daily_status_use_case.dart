import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/public/entities/public_daily_status_item.dart';
import 'package:iginx/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class GetDailyStatusUseCase implements UseCase<Either<Failure, PublicDailyStatus>, void> {
  final PublicRepository repository;

  GetDailyStatusUseCase(this.repository);

  @override
  FutureOr<Either<Failure, PublicDailyStatus>> call({required void params}) async =>
      await repository.getPublicDailyStatus();
}
