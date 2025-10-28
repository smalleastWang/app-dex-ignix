import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/data/base/result_state.dart';
import 'package:Surf/data/user/models/apply_for_login_request.dart';
import 'package:Surf/domain/user/entities/apply_for_login_resp.dart';
import 'package:Surf/domain/user/repositories/user_repository.dart';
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
