import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/public/repositories/public_repository.dart';

class GetFutureFlagUseCase extends UseCase<bool, FutureFlagCallback> {
  final PublicRepository _repository;

  GetFutureFlagUseCase(this._repository);

  @override
  FutureOr<bool> call({required FutureFlagCallback params}) async {
    return await _repository.getFutureFlag(params);
  }
}
