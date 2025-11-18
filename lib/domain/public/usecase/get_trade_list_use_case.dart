import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/public/entities/public_trade_item.dart';
import 'package:ignix/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class GetTradeListUseCase implements UseCase<Either<Failure, List<PublicTradeItem>>, void> {
  final PublicRepository repository;

  GetTradeListUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<PublicTradeItem>>> call({required void params}) async {
    Either<Failure, ListResponse<PublicTradeItem>> result = await repository.getTradeList();
    return result.fold(
      (failure) => Left(failure),
      (success) => Right(success.data ?? []),
    );
  }
}
