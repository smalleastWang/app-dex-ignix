import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';

class GetUserSelectedPositionTypeUseCase extends UseCase<String?, void> {
  final UserRepository userRepository;

  GetUserSelectedPositionTypeUseCase(this.userRepository);

  @override
  FutureOr<String?> call({required void params}) {
    return userRepository.getUserSelectedPositionType();
  }
}
