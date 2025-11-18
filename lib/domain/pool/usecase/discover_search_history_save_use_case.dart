import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/pool/repositories/pool_repository.dart';

class DiscoverSearchHistorySaveUseCase extends UseCase<void, String> {
  final PoolRepository _repository;

  DiscoverSearchHistorySaveUseCase(this._repository);

  @override
  FutureOr<void> call({required String params}) => _repository.saveDiscoverSearchHistory(params);
}
