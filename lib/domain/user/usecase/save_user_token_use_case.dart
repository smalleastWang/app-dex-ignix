import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';

class SaveUserTokenUseCase extends UseCase<void, String> {
  final UserRepository _repository;

  SaveUserTokenUseCase(this._repository);

  @override
  FutureOr<void> call({required String params}) {
    return _repository.saveAuthToken(params);
  }
}
