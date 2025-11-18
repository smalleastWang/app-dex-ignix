import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/public/entities/pair_profit_item.dart';
import 'package:ignix/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class GetPairProfitUseCase implements UseCase<Either<Failure, ListResponse<PairProfitItem>>, bool> {
  final PublicRepository repository;

  GetPairProfitUseCase(this.repository);

  @override
  FutureOr<Either<Failure, ListResponse<PairProfitItem>>> call({required bool params}) async {
    return params ? await repository.getPublicPairProfitStats() : await repository.getAccountPairProfitStats();
  }
}
