import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/user/repositories/user_repository.dart';

class GetUserSelectedOrderTypeUseCase extends UseCase<String?, void> {
  final UserRepository userRepository;

  GetUserSelectedOrderTypeUseCase(this.userRepository);

  @override
  FutureOr<String?> call({required void params}) {
    return userRepository.getUserSelectedOrderType();
  }
}
