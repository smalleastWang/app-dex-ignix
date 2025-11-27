import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/data/user/sources/user_api_service.dart';
import 'package:ignix/data/user/sources/user_api_service.exec.g.dart';
import 'package:ignix/domain/user/entities/invitee_list_item_v3.dart';
import 'package:dartz/dartz.dart';

class GetInviteeListUseCase implements UseCase<Either<Failure, List<InviteeListItemV3>>, void> {
  // final UserRepository repository;
  final UserApiService userApiService;

  GetInviteeListUseCase(this.userApiService);

  @override
  FutureOr<Either<Failure, List<InviteeListItemV3>>> call({required void params}) async {
    Either<Failure, ListResponse<InviteeListItemV3>> result = await userApiService.getInviteeListV3E();
    return result.fold(
      (failure) => Left(failure),
      (success) => Right(success.data ?? []),
    );
  }
}
