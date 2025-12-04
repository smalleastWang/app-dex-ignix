import 'dart:async';

import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/network/socket/websocket_manager_v1.dart';
import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/shared/repositories/websocket_repository.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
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
    await getIt<WebsocketManagerV1>().refreshUserToken(token);
    return result;
  }
}
