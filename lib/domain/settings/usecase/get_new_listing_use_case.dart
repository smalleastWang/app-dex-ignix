import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/settings/repositories/settings_repository.dart';

class GetNewListingUseCase implements UseCase<bool, void> {
  final SettingsRepository repository;

  GetNewListingUseCase(this.repository);

  @override
  FutureOr<bool> call({required void params}) => repository.getNewListing();
}
