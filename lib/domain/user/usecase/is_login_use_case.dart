import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';

class IsLoginUseCase extends UseCase<bool, void> {
  final UserRepository _repository;

  IsLoginUseCase(this._repository);

  @override
  FutureOr<bool> call({required void params}) async {
    final token = await _repository.getAuthToken();
    return token != null && token.isNotEmpty;
  }
}
