import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/user/entities/user_assets.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetUserAssetsUseCase extends UseCase<Either<Failure, UserAssets>, bool?> {
  final UserRepository _repository;

  GetUserAssetsUseCase(this._repository);

  @override
  FutureOr<Either<Failure, UserAssets>> call({required bool? params}) {
    return _repository.getUserAssets(fillCoinSubInfo: (params ?? true) ? "yes" : "no");
  }
}
