import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class ReverseOrderUseCase extends UseCase<Either<Failure, dynamic>, String> {
  final UserRepository _repository;

  ReverseOrderUseCase(this._repository);

  @override
  FutureOr<Either<Failure, dynamic>> call({required String params}) => _repository.reverseOrder(positionId: params);
}
