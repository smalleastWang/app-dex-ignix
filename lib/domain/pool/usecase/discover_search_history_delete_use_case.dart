import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/pool/repositories/pool_repository.dart';

class DiscoverSearchHistoryDeleteUseCase extends UseCase<void, void> {
  final PoolRepository _repository;

  DiscoverSearchHistoryDeleteUseCase(this._repository);

  @override
  FutureOr<void> call({required void params}) => _repository.deleteDiscoverSearchHistory();
}
