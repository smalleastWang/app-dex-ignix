import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/list_response.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/public/entities/public_rank_trade_item.dart';
import 'package:iginx/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class RankTradeParams {
  /// 1W、1D、7D、M1、All
  final String dateRang;

  ///  pnl, roe
  final String orderBy;

  RankTradeParams({required this.dateRang, required this.orderBy});
}

class GetRankTradeUseCase implements UseCase<Either<Failure, List<PublicRankTradeItem>>, RankTradeParams> {
  final PublicRepository repository;

  GetRankTradeUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<PublicRankTradeItem>>> call({required RankTradeParams params}) async {
    Either<Failure, ListResponse<PublicRankTradeItem>> result =
        await repository.getPublicRankTrade(dateRang: params.dateRang, orderBy: params.orderBy);
    return result.fold(
      (failure) => Left(failure),
      (success) => Right(success.data ?? []),
    );
  }
}
