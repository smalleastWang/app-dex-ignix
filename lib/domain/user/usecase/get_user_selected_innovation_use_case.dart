import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/user/repositories/user_repository.dart';

class GetUserSelectedInnovationUseCase extends UseCase<bool, String> {
  final UserRepository userRepository;

  GetUserSelectedInnovationUseCase(this.userRepository);

  @override
  FutureOr<bool> call({required String params}) {
    return userRepository.getUserInnovationByPairId(params);
  }
}
