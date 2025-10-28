import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/domain/public/entities/public_daily_status_item.dart';
import 'package:Surf/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class GetDailyStatusUseCase implements UseCase<Either<Failure, PublicDailyStatus>, void> {
  final PublicRepository repository;

  GetDailyStatusUseCase(this.repository);

  @override
  FutureOr<Either<Failure, PublicDailyStatus>> call({required void params}) async =>
      await repository.getPublicDailyStatus();
}
