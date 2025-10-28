import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/settings/entities/k_line_color_model.dart';
import 'package:Surf/domain/settings/repositories/settings_repository.dart';

class GetColorPreferenceUseCase implements UseCase<KLineColorModel, void> {
  final SettingsRepository repository;

  GetColorPreferenceUseCase(this.repository);

  @override
  FutureOr<KLineColorModel> call({required void params}) => repository.getColorPreference();
}
