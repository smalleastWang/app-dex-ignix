import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/pool/repositories/pool_repository.dart';

class DiscoverSearchHistorySaveUseCase extends UseCase<void, String> {
  final PoolRepository _repository;

  DiscoverSearchHistorySaveUseCase(this._repository);

  @override
  FutureOr<void> call({required String params}) => _repository.saveDiscoverSearchHistory(params);
}
