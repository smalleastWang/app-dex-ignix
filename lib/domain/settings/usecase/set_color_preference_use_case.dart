import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/settings/entities/k_line_color_model.dart';
import 'package:Surf/domain/settings/repositories/settings_repository.dart';

class SetColorPreferenceUseCase implements UseCase<void, KLineColorModel> {
  final SettingsRepository repository;

  SetColorPreferenceUseCase(this.repository);

  @override
  FutureOr<void> call({required KLineColorModel params}) => repository.setColorPreference(color: params);
}
