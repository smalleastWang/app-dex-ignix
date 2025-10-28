import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/pool/repositories/pool_repository.dart';

class DiscoverSearchHistoryGetUseCase extends UseCase<List<String>, void> {
  final PoolRepository _repository;

  DiscoverSearchHistoryGetUseCase(this._repository);

  @override
  FutureOr<List<String>> call({required void params}) => _repository.getDiscoverSearchHistory();
}
