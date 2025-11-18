import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';

class SaveShowOrderConfirmUseCase extends UseCase<void, bool> {
  final UserRepository userRepository;

  SaveShowOrderConfirmUseCase(this.userRepository);

  @override
  FutureOr<void> call({required bool params}) async {
    await userRepository.saveShowOrderConfirm(params);
  }
}
