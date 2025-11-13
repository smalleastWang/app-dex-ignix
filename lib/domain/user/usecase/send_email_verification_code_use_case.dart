import 'package:iginx/core/usecase/use_case.dart';
import 'package:dartz/dartz.dart';
import 'package:privy_flutter/privy_flutter.dart';

class SendEmailVerificationCodeUseCase implements UseCase<Either<Failure<void>, Success<void>>, String> {
  final Privy _privy;

  SendEmailVerificationCodeUseCase(this._privy);

  @override
  Future<Either<Failure<void>, Success<void>>> call({required String params}) async {
    await _privy.awaitReady();
    Result<void> result = await _privy.email.sendCode(params);

    if (result is Success<void>) {
      return right(result);
    } else if (result is Failure<void>) {
      return left(result);
    }
    return left(Failure(PrivyException("Send Email, Unknown Privy Exception")));
  }
}
