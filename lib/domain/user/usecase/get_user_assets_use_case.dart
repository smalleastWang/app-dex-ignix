import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/user/entities/user_assets.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetUserAssetsUseCase extends UseCase<Either<Failure, UserAssets>, bool?> {
  final UserRepository _repository;

  GetUserAssetsUseCase(this._repository);

  @override
  FutureOr<Either<Failure, UserAssets>> call({required bool? params}) {
    return _repository.getUserAssets(fillCoinSubInfo: (params ?? true) ? "yes" : "no");
  }
}
