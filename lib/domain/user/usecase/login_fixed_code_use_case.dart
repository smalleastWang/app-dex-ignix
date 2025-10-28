import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/domain/shared/repositories/websocket_repository.dart';
import 'package:Surf/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class LoginFixedCodeUseCase implements UseCase<Either<Failure, String>, void> {
  final UserRepository _userRepository;
  final WebSocketRepository _webSocketRepository;

  LoginFixedCodeUseCase(this._userRepository, this._webSocketRepository);

  @override
  FutureOr<Either<Failure, String>> call({required void params}) async {
    final result = await _userRepository.loginWithQuick();
    if (result.isLeft()) return result;

    final token = (result as Right<Failure, String>).value;
    await _webSocketRepository.refreshUserToken(token);
    return result;
  }
}
