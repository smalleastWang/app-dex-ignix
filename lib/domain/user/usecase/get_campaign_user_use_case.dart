
import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/user/entities/campaign_user.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';


class GetCampaignUserUseCase implements UseCase<Either<Failure, CampaignUser>, void> {
  final UserRepository repository;

  GetCampaignUserUseCase(this.repository);

  @override
  FutureOr<Either<Failure, CampaignUser>> call({required void params}) async => repository.getCampaignUserInfo();
}