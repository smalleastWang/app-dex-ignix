
import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/user/entities/campaign_conf.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';


class GetCampaignConfUseCase implements UseCase<Either<Failure, CampaignConf>, void> {
  final UserRepository repository;

  GetCampaignConfUseCase(this.repository);

  @override
  FutureOr<Either<Failure, CampaignConf>> call({required void params}) async => repository.getCampaignConf();
}