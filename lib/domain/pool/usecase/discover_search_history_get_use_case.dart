import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/pool/repositories/pool_repository.dart';

class DiscoverSearchHistoryGetUseCase extends UseCase<List<String>, void> {
  final PoolRepository _repository;

  DiscoverSearchHistoryGetUseCase(this._repository);

  @override
  FutureOr<List<String>> call({required void params}) => _repository.getDiscoverSearchHistory();
}
