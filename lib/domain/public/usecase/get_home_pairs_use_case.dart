import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/list_response.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/public/entities/home_pairs_item.dart';
import 'package:iginx/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class GetHomePairsUseCase implements UseCase<Either<Failure, List<HomePairsItem>>, void> {
  final PublicRepository repository;

  GetHomePairsUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<HomePairsItem>>> call({required void params}) async {
    Either<Failure, ListResponse<HomePairsItem>> result = await repository.getHomeParis();
    return result.fold(
      (failure) => Left(failure),
      (success) => Right(success.list ?? []),
    );
  }
}
