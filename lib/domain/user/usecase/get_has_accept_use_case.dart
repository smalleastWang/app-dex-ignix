import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';

class GetHasAcceptUseCase extends UseCase<bool?, void> {
  final UserRepository _repository;

  GetHasAcceptUseCase(this._repository);

  @override
  FutureOr<bool?> call({required void params}) => _repository.getHasAccept();
}
