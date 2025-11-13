import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/pool/entities/pair_list_item.dart';
import 'package:iginx/domain/pool/repositories/pool_repository.dart';

class DiscoverSearchUseCase extends UseCase<List<PairListItem>, String> {
  final PoolRepository _repository;

  DiscoverSearchUseCase(this._repository);

  @override
  FutureOr<List<PairListItem>> call({required String params}) => _repository.searchDiscoverSearchHistory(params);
}
