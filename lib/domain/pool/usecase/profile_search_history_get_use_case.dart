import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/pool/repositories/pool_repository.dart';

class ProfileSearchHistoryGetUseCase extends UseCase<List<String>, void> {
  final PoolRepository _repository;

  ProfileSearchHistoryGetUseCase(this._repository);

  @override
  FutureOr<List<String>> call({required void params}) => _repository.getProfileSearchHistory();
}
