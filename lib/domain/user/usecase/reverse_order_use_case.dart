import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class ReverseOrderUseCase extends UseCase<Either<Failure, dynamic>, String> {
  final UserRepository _repository;

  ReverseOrderUseCase(this._repository);

  @override
  FutureOr<Either<Failure, dynamic>> call({required String params}) => _repository.reverseOrder(positionId: params);
}
