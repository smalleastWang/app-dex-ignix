import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/data/user/models/apply_for_login_request.dart';
import 'package:ignix/domain/user/entities/apply_for_login_resp.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class ApplyForLoginUseCase implements UseCase<Either<Failure, ApplyForLoginResp>, String> {
  final UserRepository repository;

  ApplyForLoginUseCase(this.repository);

  @override
  FutureOr<Either<Failure, ApplyForLoginResp>> call({required String params}) async {
    return repository.applyForLogin(
      ApplyForLoginRequest(
        type: "apply",
        code: params,
      ),
    );
  }
}
