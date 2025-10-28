import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/settings/repositories/settings_repository.dart';

class GetAccountRelatedUseCase implements UseCase<void, void> {
  final SettingsRepository repository;

  GetAccountRelatedUseCase(this.repository);

  @override
  FutureOr<void> call({required void params}) => repository.getAccountRelated();
}
