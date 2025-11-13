import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';

class SaveHasAcceptUseCase extends UseCase<void, bool> {
  final UserRepository _repository;

  SaveHasAcceptUseCase(this._repository);

  @override
  FutureOr<void> call({required bool params}) {
    return _repository.saveHasAccept(params);
  }
}
