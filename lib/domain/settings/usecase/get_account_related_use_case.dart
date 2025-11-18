import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/settings/repositories/settings_repository.dart';

class GetAccountRelatedUseCase implements UseCase<void, void> {
  final SettingsRepository repository;

  GetAccountRelatedUseCase(this.repository);

  @override
  FutureOr<void> call({required void params}) => repository.getAccountRelated();
}
