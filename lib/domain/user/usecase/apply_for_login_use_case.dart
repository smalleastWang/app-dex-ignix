import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/core/utils/request_headers_utils.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/data/user/models/apply_for_login_request.dart';
// import 'package:ignix/domain/user/entities/apply_for_login_resp.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class ApplyForLoginUseCase implements UseCase<Either<Failure, dynamic>, String> {
  final UserRepository repository;

  ApplyForLoginUseCase(this.repository);

  @override
  FutureOr<Either<Failure, dynamic>> call({required String params}) async {
    String deviceModel = await RequestHeadersUtils.getDeviceModel();
    String deviceName = await RequestHeadersUtils.getDeviceName();
    return repository.applyForLogin(
      ApplyForLoginRequest(
        deviceInfo: '$deviceName($deviceModel)',
        code: params,
      ),
    );
  }
}
