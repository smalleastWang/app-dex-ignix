import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/public/entities/public_app_info.dart';
import 'package:ignix/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class GetAppInfoUseCase implements UseCase<Either<Failure, PublicAppInfo>, void> {
  final PublicRepository repository;

  GetAppInfoUseCase(this.repository);

  @override
  FutureOr<Either<Failure, PublicAppInfo>> call({required void params}) async => await repository.getAppInfo();
}
