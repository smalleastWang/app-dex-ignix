import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/settings/entities/k_line_color_model.dart';
import 'package:ignix/domain/settings/repositories/settings_repository.dart';

class GetColorPreferenceUseCase implements UseCase<KLineColorModel, void> {
  final SettingsRepository repository;

  GetColorPreferenceUseCase(this.repository);

  @override
  FutureOr<KLineColorModel> call({required void params}) => repository.getColorPreference();
}
