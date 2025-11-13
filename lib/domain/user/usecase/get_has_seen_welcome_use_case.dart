import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';

class GetHasSeenWelcomeUseCase extends UseCase<bool?, void> {
  final UserRepository _repository;

  GetHasSeenWelcomeUseCase(this._repository);

  @override
  FutureOr<bool?> call({required void params}) => _repository.getHasSeenWelcome();
}
