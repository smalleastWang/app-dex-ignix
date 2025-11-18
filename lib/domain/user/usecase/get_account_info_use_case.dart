import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/user/entities/account_info.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetAccountInfoUseCase implements UseCase<Either<Failure, AccountInfo>, void> {
  final UserRepository repository;

  GetAccountInfoUseCase(this.repository);

  @override
  FutureOr<Either<Failure, AccountInfo>> call({required void params}) => repository.getAccountInfo();
}
