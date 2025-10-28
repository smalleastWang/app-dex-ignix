import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/data/base/base_list_response.dart';
import 'package:Surf/data/base/page_params.dart';
import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/domain/user/entities/position_history_item.dart';
import 'package:Surf/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetPositionHistoryUseCase
    extends UseCase<Either<Failure, BaseListResponse<List<PositionHistoryItem>>>, PageParams> {
  final UserRepository _repository;

  GetPositionHistoryUseCase(this._repository);

  @override
  FutureOr<Either<Failure, BaseListResponse<List<PositionHistoryItem>>>> call({required PageParams params}) {
    return _repository.getPositionHistory(pageNum: params.pageNumber, pageSize: params.pageSize);
  }
}
