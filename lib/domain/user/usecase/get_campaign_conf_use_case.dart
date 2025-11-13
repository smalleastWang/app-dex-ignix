
import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/user/entities/campaign_conf.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';


class GetCampaignConfUseCase implements UseCase<Either<Failure, CampaignConf>, void> {
  final UserRepository repository;

  GetCampaignConfUseCase(this.repository);

  @override
  FutureOr<Either<Failure, CampaignConf>> call({required void params}) async => repository.getCampaignConf();
}