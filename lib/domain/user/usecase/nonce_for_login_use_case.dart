import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/user/entities/nonce_for_login.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class NonceForLoginUseCase implements UseCase<Either<Failure, NonceForLogin>, String> {
  final UserRepository repository;

  NonceForLoginUseCase(this.repository);

  @override
  FutureOr<Either<Failure, NonceForLogin>> call({required String params}) => repository.nonceForLogin(address: params);
}
