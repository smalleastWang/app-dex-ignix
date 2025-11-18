import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/pool/repositories/pool_repository.dart';

class DiscoverSearchHistoryDeleteUseCase extends UseCase<void, void> {
  final PoolRepository _repository;

  DiscoverSearchHistoryDeleteUseCase(this._repository);

  @override
  FutureOr<void> call({required void params}) => _repository.deleteDiscoverSearchHistory();
}
