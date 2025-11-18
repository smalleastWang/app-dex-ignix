import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/market/entities/k_line_item.dart';
import 'package:ignix/domain/market/repositories/market_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_k_line_data_use_case.freezed.dart';

@freezed
abstract class GetKLineParams with _$GetKLineParams {
  const factory GetKLineParams({
    required String pairId,
    required String granularity,
  }) = _GetKLineParams;
}

class GetKLineDataUseCase extends UseCase<Either<Failure, List<KLineItem>>, GetKLineParams> {
  final MarketRepository _repository;

  GetKLineDataUseCase(this._repository);

  @override
  FutureOr<Either<Failure, List<KLineItem>>> call({required GetKLineParams params}) {
    return _repository.getKLineData(
      pairId: params.pairId,
      granularity: params.granularity,
    );
  }
}
