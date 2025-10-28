import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/public/repositories/public_repository.dart';

class SetFutureFlagEndUseCase extends UseCase<bool, void> {
  final PublicRepository _repository;

  SetFutureFlagEndUseCase(this._repository);

  @override
  FutureOr<bool> call({required void params}) async {
    return await _repository.setFutureFlagEnd();
  }
}
