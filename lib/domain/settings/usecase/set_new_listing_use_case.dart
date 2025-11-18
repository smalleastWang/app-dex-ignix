import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/settings/repositories/settings_repository.dart';

class SetNewListingUseCase implements UseCase<void, bool> {
  final SettingsRepository repository;

  SetNewListingUseCase(this.repository);

  @override
  FutureOr<void> call({required bool params}) => repository.setNewListing(isNewListing: params);
}
