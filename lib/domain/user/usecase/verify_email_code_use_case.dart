import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:dartz/dartz.dart';
import 'package:privy_flutter/privy_flutter.dart';

class VerifyEmailCodeParams {
  final String email;
  final String code;

  VerifyEmailCodeParams({
    required this.email,
    required this.code,
  });
}

class VerifyEmailCodeUseCase implements UseCase<Either<PrivyException, PrivyUser>, VerifyEmailCodeParams> {
  final Privy _privy;

  VerifyEmailCodeUseCase(this._privy);

  @override
  Future<Either<PrivyException, PrivyUser>> call({required VerifyEmailCodeParams params}) async {
    try {
      final Result<PrivyUser> result =
          await _privy.email.loginWithCode(code: params.code, email: params.email).timeout(const Duration(seconds: 10));

      if (result is Success<PrivyUser>) {
        return right(result.value);
      } else if (result is Failure<PrivyUser>) {
        return left(result.error);
      }
      return left(PrivyException("Verify Email Code, Unknown Privy Exception"));
    } catch (e) {
      return left(PrivyException("Verify Email Code, Unknown Privy Exception"));
    }
  }
}
