import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/data/base/list_response.dart';
import 'package:iginx/data/base/result_state.dart';
import 'package:iginx/domain/user/entities/assets_record_item.dart';
import 'package:iginx/domain/user/entities/assets_record_type.dart';
import 'package:iginx/domain/user/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class GetAssetsRecordUseCase implements UseCase<Either<Failure, List<AssetsRecordItem>>, AssetsRecordType> {
  final UserRepository repository;

  GetAssetsRecordUseCase(this.repository);

  @override
  FutureOr<Either<Failure, List<AssetsRecordItem>>> call({required AssetsRecordType params}) async {
    Either<Failure, ListResponse<AssetsRecordItem>> result = await repository.getAssetsRecord(action: params);
    return result.fold(
      (failure) => Left(failure),
      (success) => Right(success.list ?? []),
    );
  }
}
