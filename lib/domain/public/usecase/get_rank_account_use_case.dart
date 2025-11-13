import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/list_response.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/public/entities/public_rank_account_item.dart';
import 'package:iginx/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class RankAccountParams {
  /// 1W、1D、7D、M1、All
  final String dateRang;

  ///  pnl, pnl_asc
  final String orderBy;

  RankAccountParams({required this.dateRang, required this.orderBy});
}

class GetRankAccountUseCase implements UseCase<Either<Failure, List<PublicRankAccountItem>>, RankAccountParams> {
  final PublicRepository repository;

  GetRankAccountUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<PublicRankAccountItem>>> call({required RankAccountParams params}) async {
    Either<Failure, ListResponse<PublicRankAccountItem>> result =
        await repository.getPublicRankAccount(dateRang: params.dateRang, orderBy: params.orderBy);
    return result.fold(
      (failure) => Left(failure),
      (success) => Right(success.data ?? []),
    );
  }
}
