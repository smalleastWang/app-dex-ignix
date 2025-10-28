import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/domain/user/entities/account_info.dart';
import 'package:Surf/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class UpdateUserNameUseCase implements UseCase<Either<Failure, AccountInfo>, String> {
  final UserRepository repository;

  UpdateUserNameUseCase(this.repository);

  @override
  FutureOr<Either<Failure, AccountInfo>> call({required String params}) => repository.updateUserName(userName: params);
}
