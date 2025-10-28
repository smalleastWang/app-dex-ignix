import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/data/base/list_response.dart';
import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/domain/public/entities/pair_profit_item.dart';
import 'package:Surf/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class GetPairProfitUseCase implements UseCase<Either<Failure, ListResponse<PairProfitItem>>, bool> {
  final PublicRepository repository;

  GetPairProfitUseCase(this.repository);

  @override
  FutureOr<Either<Failure, ListResponse<PairProfitItem>>> call({required bool params}) async {
    return params ? await repository.getPublicPairProfitStats() : await repository.getAccountPairProfitStats();
  }
}
