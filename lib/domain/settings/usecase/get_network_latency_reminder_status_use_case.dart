import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/settings/repositories/settings_repository.dart';

class GetNetworkLatencyReminderStatusUseCase extends UseCase<bool, void> {
  final SettingsRepository _settingsRepository;

  GetNetworkLatencyReminderStatusUseCase(this._settingsRepository);

  @override
  FutureOr<bool> call({required void params}) {
    return _settingsRepository.getNetworkLatencyReminderStatus();
  }
}
