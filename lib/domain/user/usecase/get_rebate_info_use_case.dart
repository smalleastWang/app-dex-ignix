import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/user/entities/rebate_info_item.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetRebateInfoUseCase implements UseCase<Either<Failure, RebateInfoItem>, void> {
  final UserRepository repository;

  GetRebateInfoUseCase(this.repository);

  @override
  FutureOr<Either<Failure, RebateInfoItem>> call({required void params}) async => repository.getRebateInfo();
}
