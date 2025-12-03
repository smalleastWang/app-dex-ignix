import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/list_response.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/data/user/sources/user_api_service.dart';
import 'package:ignix/data/user/sources/user_api_service.exec.g.dart';
import 'package:ignix/domain/user/entities/rebate_list_item_v3.dart';
import 'package:dartz/dartz.dart';

class GetRebateListUseCase implements UseCase<Either<Failure, List<RebateListItemV3>>, void> {
  final UserApiService userApiService;

  GetRebateListUseCase(this.userApiService);

  @override
  FutureOr<Either<Failure, List<RebateListItemV3>>> call({required void params}) async {
    Either<Failure, ListResponse<RebateListItemV3>> result = await userApiService.getRebateListV3E();
    return result.fold(
      (failure) => Left(failure),
      (success) => Right(success.list ?? []),
    );
  }
}
