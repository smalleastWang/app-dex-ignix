import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/pool/repositories/pool_repository.dart';
import 'package:ignix/service/favorite_service.dart';
import 'package:dartz/dartz.dart';

class ChangePairFavStateUseCaseParams {
  final String pairId;
  final bool isFav;

  ChangePairFavStateUseCaseParams({required this.pairId, required this.isFav});
}

class ChangePairFavStateUseCase extends UseCase<Either<Failure, bool>, ChangePairFavStateUseCaseParams> {
  final PoolRepository _repository;
  final FavoriteService _favoriteService;

  ChangePairFavStateUseCase(this._repository, this._favoriteService);

  @override
  FutureOr<Either<Failure, bool>> call({required ChangePairFavStateUseCaseParams params}) async {
    final result = await _repository.changePairFavState(
      pairId: params.pairId,
      isFav: params.isFav,
    );

    await _favoriteService.forceRefresh();

    return result;
  }
}
