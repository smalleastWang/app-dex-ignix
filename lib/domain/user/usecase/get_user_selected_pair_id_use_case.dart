import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';

class GetUserSelectedPairIdUseCase extends UseCase<String?, void> {
  final UserRepository userRepository;

  GetUserSelectedPairIdUseCase(this.userRepository);

  @override
  FutureOr<String?> call({required void params}) async {
    return await userRepository.getUserSelectedPairId();
  }
}
