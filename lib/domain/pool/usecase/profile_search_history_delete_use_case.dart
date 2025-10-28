import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/pool/repositories/pool_repository.dart';

class ProfileSearchHistoryDeleteUseCase extends UseCase<void, void> {
  final PoolRepository _repository;

  ProfileSearchHistoryDeleteUseCase(this._repository);

  @override
  FutureOr<void> call({required void params}) => _repository.deleteProfileSearchHistory();
}
