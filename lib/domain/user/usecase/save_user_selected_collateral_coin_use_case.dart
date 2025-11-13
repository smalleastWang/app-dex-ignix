import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';

class SaveUserSelectedCollateralCoinUseCase extends UseCase<void, String> {
  final UserRepository userRepository;

  SaveUserSelectedCollateralCoinUseCase(this.userRepository);

  @override
  FutureOr<void> call({required String params}) {
    userRepository.saveUserSelectedCollateralCoin(params);
  }
}
