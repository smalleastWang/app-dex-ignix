import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/list_response.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/user/entities/assets_record_by_actions_item.dart';
import 'package:iginx/domain/user/entities/assets_record_type.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetAssetsRecordByActionsUseCase
    implements UseCase<Either<Failure, List<AssetsRecordByActionsItem>>, List<AssetsRecordType>?> {
  final UserRepository repository;

  GetAssetsRecordByActionsUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<AssetsRecordByActionsItem>>> call({required List<AssetsRecordType>? params}) async {
    List<AssetsRecordType> actions = params ?? [AssetsRecordType.internalWithdraw, AssetsRecordType.internalDeposit];
    Either<Failure, ListResponse<AssetsRecordByActionsItem>> result =
        await repository.getAssetsRecordByActions(actions: actions);
    return result.fold(
      (failure) => Left(failure),
      (success) => Right(success.list ?? []),
    );
  }
}
