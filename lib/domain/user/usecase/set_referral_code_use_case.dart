import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/data/user/models/set_referral_code_request.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class SetReferralCodeUseCase implements UseCase<Either<Failure, void>, SetReferralCodeRequest> {
  final UserRepository repository;

  SetReferralCodeUseCase(this.repository);

  @override
  FutureOr<Either<Failure, void>> call({required SetReferralCodeRequest params}) => repository.setReferralCode(params: params);
}
