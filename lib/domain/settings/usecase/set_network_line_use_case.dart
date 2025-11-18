import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/settings/repositories/settings_repository.dart';

class SetNetworkLineUseCase implements UseCase<void, String> {
  final SettingsRepository repository;

  SetNetworkLineUseCase(this.repository);

  @override
  FutureOr<void> call({required String params}) => repository.setNetworkLine(baseUrl: params);
}
