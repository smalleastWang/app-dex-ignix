import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/settings/repositories/settings_repository.dart';

class SaveNetworkLatencyReminderStatusUseCase extends UseCase<void, bool> {
  final SettingsRepository _settingsRepository;

  SaveNetworkLatencyReminderStatusUseCase(this._settingsRepository);

  @override
  Future<void> call({required bool params}) async {
    return _settingsRepository.setNetworkLatencyReminderStatus(isNetworkLatencyReminderStatus: params);
  }
}
