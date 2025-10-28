import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/user/repositories/user_repository.dart';

class SaveMaxLeverageChangeAlertUseCase extends UseCase<void, bool> {
  final UserRepository userRepository;

  SaveMaxLeverageChangeAlertUseCase(this.userRepository);

  @override
  FutureOr<void> call({required bool params}) async {
    await userRepository.saveMaxLeverageChangeAlert(params);
  }
}
