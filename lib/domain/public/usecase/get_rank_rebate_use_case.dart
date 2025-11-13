import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/list_response.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/public/entities/public_rank_rebate_item.dart';
import 'package:iginx/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class GetRankRebateUseCase implements UseCase<Either<Failure, List<PublicRankRebateItem>>, void> {
  final PublicRepository repository;

  GetRankRebateUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<PublicRankRebateItem>>> call({required void params}) async {
    Either<Failure, ListResponse<PublicRankRebateItem>> result = await repository.getPublicRankRebate();
    return result.fold(
      (failure) => Left(failure),
      (success) => Right(success.data ?? []),
    );
  }
}
