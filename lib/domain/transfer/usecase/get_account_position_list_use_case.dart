import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/data/base/list_response.dart';
import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/domain/transfer/repositories/transfer_repository.dart';
import 'package:Surf/domain/user/entities/position_item.dart';
import 'package:dartz/dartz.dart';

class GetAccountPositionListUseCase implements UseCase<Either<Failure, List<PositionItem>>, void> {
  final TransferRepository repository;

  GetAccountPositionListUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<PositionItem>>> call({required void params}) async {
    Either<Failure, ListResponse<PositionItem>> result = await repository.getAccountPositionList();
    return result.fold(
      (failure) => Left(failure),
      (success) => Right(success.data ?? []),
    );
  }
}
