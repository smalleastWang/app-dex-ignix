import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';

class SaveUserSelectedInnovationUseCase extends UseCase<void, String> {
  final UserRepository userRepository;

  SaveUserSelectedInnovationUseCase(this.userRepository);

  @override
  FutureOr<void> call({required String params}) {
    return userRepository.saveUserInnovationByPairId(params);
  }
}
