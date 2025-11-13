import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/list_response.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/user/entities/invitee_list_item.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetInviteeListUseCase implements UseCase<Either<Failure, List<InviteeListItem>>, void> {
  final UserRepository repository;

  GetInviteeListUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<InviteeListItem>>> call({required void params}) async {
    Either<Failure, ListResponse<InviteeListItem>> result = await repository.getInviteeListV2();
    return result.fold(
      (failure) => Left(failure),
      (success) => Right(success.data ?? []),
    );
  }
}
