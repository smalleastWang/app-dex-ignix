import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/public/repositories/public_repository.dart';

class GetFutureFlagUseCase extends UseCase<bool, FutureFlagCallback> {
  final PublicRepository _repository;

  GetFutureFlagUseCase(this._repository);

  @override
  FutureOr<bool> call({required FutureFlagCallback params}) async {
    return await _repository.getFutureFlag(params);
  }
}
