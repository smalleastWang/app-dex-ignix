import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/base_list_response.dart';
import 'package:iginx/data/base/page_params.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/user/entities/open_order_item.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetOpenOrderUseCase extends UseCase<Either<Failure, BaseListResponse<List<OpenOrderItem>>>, PageParams> {
  final UserRepository _repository;

  GetOpenOrderUseCase(this._repository);

  @override
  FutureOr<Either<Failure, BaseListResponse<List<OpenOrderItem>>>> call({required PageParams params}) {
    return _repository.getOpenOrder(pageNum: params.pageNumber, pageSize: params.pageSize, status: "Pending");
  }
}
