import 'dart:async';
import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/settings/repositories/settings_repository.dart';

class SetLanguageCodeUseCase implements UseCase<void, String> {
  final SettingsRepository repository;

  SetLanguageCodeUseCase(this.repository);

  @override
  FutureOr<void> call({required String params}) => repository.setLanguageCode(languageCode: params);
}
