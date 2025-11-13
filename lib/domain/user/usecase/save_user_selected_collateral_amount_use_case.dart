import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';

class SaveUserSelectedCollateralAmountUseCase extends UseCase<void, String> {
  final UserRepository userRepository;

  SaveUserSelectedCollateralAmountUseCase(this.userRepository);

  @override
  FutureOr<void> call({required String params}) {
    userRepository.saveUserSelectedCollateralAmount(params);
  }
}
