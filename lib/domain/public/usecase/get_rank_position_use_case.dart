import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/public/entities/public_rank_position_item.dart';
import 'package:ignix/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class RankPositionParams {
  /// 1W、1D、7D、M1、All
  final String dateRang;

  ///  pnl, roe
  final String orderBy;

  RankPositionParams({required this.dateRang, required this.orderBy});
}

class GetRankPositionUseCase implements UseCase<Either<Failure, List<PublicRankPositionItem>>, RankPositionParams> {
  final PublicRepository repository;

  GetRankPositionUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<PublicRankPositionItem>>> call({required RankPositionParams params}) async {
    Either<Failure, ListResponse<PublicRankPositionItem>> result =
    await repository.getPublicRankPosition(dateRang: params.dateRang, orderBy: params.orderBy);
    return result.fold(
          (failure) => Left(failure),
          (success) => Right(success.list ?? []),
    );
  }
}
