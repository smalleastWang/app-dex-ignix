import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/user/entities/rebate_info_item.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetRebateInfoUseCase implements UseCase<Either<Failure, RebateInfoItem>, void> {
  final UserRepository repository;

  GetRebateInfoUseCase(this.repository);

  @override
  FutureOr<Either<Failure, RebateInfoItem>> call({required void params}) async => repository.getRebateInfo();
}
