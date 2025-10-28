import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/user/repositories/user_repository.dart';

class SaveUserSelectedPositionModeUseCase extends UseCase<void, String> {
  final UserRepository userRepository;

  SaveUserSelectedPositionModeUseCase(this.userRepository);

  @override
  FutureOr<void> call({required String params}) {
    userRepository.saveUserSelectedPositionMode(params);
  }
}
