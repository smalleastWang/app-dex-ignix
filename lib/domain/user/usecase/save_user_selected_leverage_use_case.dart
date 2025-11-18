import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';

class SaveUserSelectedLeverageUseCase extends UseCase<void, String> {
  final UserRepository userRepository;

  SaveUserSelectedLeverageUseCase(this.userRepository);

  @override
  FutureOr<void> call({required String params}) {
    userRepository.saveUserSelectedLeverage(params);
  }
}
