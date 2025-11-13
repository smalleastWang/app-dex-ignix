import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';

class GetUserSelectedCollateralAmountUseCase extends UseCase<String?, void> {
  final UserRepository userRepository;

  GetUserSelectedCollateralAmountUseCase(this.userRepository);

  @override
  FutureOr<String?> call({required void params}) {
    return userRepository.getUserSelectedCollateralAmount();
  }
}
