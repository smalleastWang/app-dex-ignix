import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/settings/entities/k_line_color_model.dart';
import 'package:iginx/domain/settings/repositories/settings_repository.dart';

class SetColorPreferenceUseCase implements UseCase<void, KLineColorModel> {
  final SettingsRepository repository;

  SetColorPreferenceUseCase(this.repository);

  @override
  FutureOr<void> call({required KLineColorModel params}) => repository.setColorPreference(color: params);
}
