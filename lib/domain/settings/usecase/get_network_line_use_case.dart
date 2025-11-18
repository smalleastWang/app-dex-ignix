import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/settings/repositories/settings_repository.dart';

class GetNetworkLineUseCase implements UseCase<String, void> {
  final SettingsRepository repository;

  GetNetworkLineUseCase(this.repository);

  @override
  FutureOr<String> call({required void params}) async => await repository.getNetworkLine();
}
