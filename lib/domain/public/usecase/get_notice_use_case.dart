import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/public/entities/notices_info.dart';
import 'package:iginx/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class GetNoticeUseCase implements UseCase<Either<Failure, NoticesInfo>, void> {
  final PublicRepository repository;

  GetNoticeUseCase(this.repository);

  @override
  FutureOr<Either<Failure, NoticesInfo>> call({required void params}) async {
    return repository.getNotices();
  }
}
