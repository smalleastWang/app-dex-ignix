import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/user/entities/rebate_list_item.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetRebateListUseCase implements UseCase<Either<Failure, List<RebateListItem>>, void> {
  final UserRepository repository;

  GetRebateListUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<RebateListItem>>> call({required void params}) async {
    Either<Failure, ListResponse<RebateListItem>> result = await repository.getRebateList();
    return result.fold(
      (failure) => Left(failure),
      (success) => Right(success.data ?? []),
    );
  }
}
