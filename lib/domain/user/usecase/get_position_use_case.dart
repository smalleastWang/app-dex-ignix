import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/page_params.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/user/entities/position_list_response.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetPositionUseCase extends UseCase<Either<Failure, PositionListResponse>, PageParams> {
  final UserRepository _repository;

  GetPositionUseCase(this._repository);

  @override
  FutureOr<Either<Failure, PositionListResponse>> call({required PageParams params}) {
    return _repository.getPositions(pageNum: params.pageNumber, pageSize: params.pageSize, status: "Holding");
  }
}
