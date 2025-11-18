import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/data/base/result_state.dart';
import 'package:ignix/domain/public/entities/notices_info.dart';
import 'package:ignix/domain/public/repositories/public_repository.dart';
import 'package:dartz/dartz.dart';

class GetNoticeUseCase implements UseCase<Either<Failure, NoticesInfo>, void> {
  final PublicRepository repository;

  GetNoticeUseCase(this.repository);

  @override
  FutureOr<Either<Failure, NoticesInfo>> call({required void params}) async {
    return repository.getNotices();
  }
}
