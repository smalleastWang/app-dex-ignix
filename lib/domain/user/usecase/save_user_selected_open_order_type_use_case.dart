import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';

class SaveUserSelectedOpenOrderTypeUseCase extends UseCase<void, String> {
  final UserRepository userRepository;

  SaveUserSelectedOpenOrderTypeUseCase(this.userRepository);

  @override
  FutureOr<void> call({required String params}) {
    userRepository.saveUserSelectedOpenOrderType(params);
  }
}
