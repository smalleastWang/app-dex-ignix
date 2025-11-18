import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';

class GetUserSelectedInnovationUseCase extends UseCase<bool, String> {
  final UserRepository userRepository;

  GetUserSelectedInnovationUseCase(this.userRepository);

  @override
  FutureOr<bool> call({required String params}) {
    return userRepository.getUserInnovationByPairId(params);
  }
}
