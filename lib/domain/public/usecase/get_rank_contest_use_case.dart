import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/list_response.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/public/entities/public_rank_contest_item.dart';
import 'package:iginx/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class GetRankContestUseCase implements UseCase<Either<Failure, List<PublicRankContestItem>>, void> {
  final PublicRepository repository;

  GetRankContestUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<PublicRankContestItem>>> call({required void params}) async {
    Either<Failure, ListResponse<PublicRankContestItem>> result = await repository.getPublicRankContest();
    return result.fold(
      (failure) => Left(failure),
      (success) => Right(success.list ?? []),
    );
  }
}
