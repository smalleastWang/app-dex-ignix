import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';

class GetUserSelectedOpenOrderTypeUseCase extends UseCase<String?, void> {
  final UserRepository userRepository;

  GetUserSelectedOpenOrderTypeUseCase(this.userRepository);

  @override
  FutureOr<String?> call({required void params}) {
    return userRepository.getUserSelectedOpenOrderType();
  }
}
