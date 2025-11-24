import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/public/entities/public_platform_status_item.dart';
import 'package:ignix/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class GetPlatformStatusUseCase implements UseCase<Either<Failure, PublicPlatformStatus>, void> {
  final PublicRepository repository;

  GetPlatformStatusUseCase(this.repository);

  @override
  FutureOr<Either<Failure, PublicPlatformStatus>> call({required void params}) async =>
      await repository.getPublicPlatformStatus();
}
