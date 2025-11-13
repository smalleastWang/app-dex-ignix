import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';

class GetShowOrderConfirmUseCase extends UseCase<bool, void> {
  final UserRepository userRepository;

  GetShowOrderConfirmUseCase(this.userRepository);

  @override
  FutureOr<bool> call({required void params}) async {
    return await userRepository.getShowOrderConfirm() ?? true;
  }
}
