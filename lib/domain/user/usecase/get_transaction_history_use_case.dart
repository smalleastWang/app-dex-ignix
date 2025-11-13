import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/base_list_response.dart';
import 'package:iginx/data/base/page_params.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/user/entities/transaction_history_item.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetTransactionHistoryUseCase
    extends UseCase<Either<Failure, BaseListResponse<List<TransactionHistoryItem>>>, PageParams> {
  final UserRepository _repository;

  GetTransactionHistoryUseCase(this._repository);

  @override
  FutureOr<Either<Failure, BaseListResponse<List<TransactionHistoryItem>>>> call({required PageParams params}) {
    return _repository.getTransactionHistory(pageNum: params.pageNumber, pageSize: params.pageSize);
  }
}
