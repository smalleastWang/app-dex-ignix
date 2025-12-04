import 'dart:async';

import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/network/socket/websocket_manager_v1.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/shared/repositories/websocket_repository.dart';
import 'package:ignix/domain/user/entities/login_auth_token_resp.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:ignix/domain/user/req/nonce_login_request.dart';
import 'package:dartz/dartz.dart';

import '../../../core/usecase/use_case.dart';
import '../../../data/user/models/login_request.dart';

class LoginParams {
  final bool isNonce;
  final String? accessToken;
  final String? identityToken;
  final String? email;

  final String? address;
  final String? signature;

  LoginParams({
    required this.isNonce,
    this.accessToken,
    this.identityToken,
    this.email,
    this.address,
    this.signature,
  });
}

class LoginUseCase implements UseCase<Either<Failure, String>, LoginParams> {
  final UserRepository _userRepository;
  final WebSocketRepository _webSocketRepository;

  LoginUseCase(this._userRepository, this._webSocketRepository);

  @override
  FutureOr<Either<Failure, String>> call({required LoginParams params}) async {
    LoginRequest? loginRequest = params.isNonce
        ? null
        : LoginRequest(
            pf: "privy",
            method: "email",
            accessToken: params.accessToken ?? "",
            address: params.email ?? "",
            identityToken: params.identityToken ?? "",
          );

    NonceLoginRequest? nonceLoginRequest = params.isNonce
        ? NonceLoginRequest(
            address: params.address ?? "",
            signature: params.signature ?? "",
          )
        : null;

    final result = await _userRepository.loginWithToken(
      loginRequest: loginRequest,
      nonceLoginReuest: nonceLoginRequest,
    );
    // if (result.isLeft()) return result;
    if (result.isLeft()) {
      return Left((result as Left<Failure, LoginAuthTokenResp>).value);
    }

    final data = (result as Right<Failure, LoginAuthTokenResp>).value;
    final token = data.accessToken ?? "";

    await _webSocketRepository.refreshUserToken(token);
    await getIt<WebsocketManagerV1>().refreshUserToken(token);
    return Right(token);
  }
}
