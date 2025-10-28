import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/user/repositories/user_repository.dart';

class GetMaxLeverageChangeAlertUseCase extends UseCase<bool, void> {
  final UserRepository userRepository;

  GetMaxLeverageChangeAlertUseCase(this.userRepository);

  @override
  FutureOr<bool> call({required void params}) async {
    return await userRepository.getMaxLeverageChangeAlert();
  }
}
