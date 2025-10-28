import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/user/repositories/user_repository.dart';

class GetUserTokenUseCase extends UseCase<String?, void> {
  final UserRepository _repository;

  GetUserTokenUseCase(this._repository);

  @override
  FutureOr<String?> call({required void params}) {
    return _repository.getAuthToken();
  }
}
