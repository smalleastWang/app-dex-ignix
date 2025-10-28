import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/settings/repositories/settings_repository.dart';

class GetNetworkLineUseCase implements UseCase<String, void> {
  final SettingsRepository repository;

  GetNetworkLineUseCase(this.repository);

  @override
  FutureOr<String> call({required void params}) async => await repository.getNetworkLine();
}
