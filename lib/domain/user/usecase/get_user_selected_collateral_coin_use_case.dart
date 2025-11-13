import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';

class GetUserSelectedCollateralCoinUseCase extends UseCase<String?, void> {
  final UserRepository userRepository;

  GetUserSelectedCollateralCoinUseCase(this.userRepository);

  @override
  FutureOr<String?> call({required void params}) async {
    return await userRepository.getUserSelectedCollateralCoin();
  }
}
