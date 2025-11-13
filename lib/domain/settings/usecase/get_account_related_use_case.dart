import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/settings/repositories/settings_repository.dart';

class GetAccountRelatedUseCase implements UseCase<void, void> {
  final SettingsRepository repository;

  GetAccountRelatedUseCase(this.repository);

  @override
  FutureOr<void> call({required void params}) => repository.getAccountRelated();
}
