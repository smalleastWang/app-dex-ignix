import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';

class GetMaxLeverageChangeAlertUseCase extends UseCase<bool, void> {
  final UserRepository userRepository;

  GetMaxLeverageChangeAlertUseCase(this.userRepository);

  @override
  FutureOr<bool> call({required void params}) async {
    return await userRepository.getMaxLeverageChangeAlert();
  }
}
