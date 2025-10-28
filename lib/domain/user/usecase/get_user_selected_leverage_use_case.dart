import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/user/repositories/user_repository.dart';

class GetUserSelectedLeverageUseCase extends UseCase<String?, void> {
  final UserRepository userRepository;

  GetUserSelectedLeverageUseCase(this.userRepository);

  @override
  FutureOr<String?> call({required void params}) {
    return userRepository.getUserSelectedLeverage();
  }
}
