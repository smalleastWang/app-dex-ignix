import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/pool/repositories/pool_repository.dart';

class ProfileSearchHistorySaveUseCase extends UseCase<void, String> {
  final PoolRepository _repository;

  ProfileSearchHistorySaveUseCase(this._repository);

  @override
  FutureOr<void> call({required String params}) => _repository.saveProfileSearchHistory(params);
}
