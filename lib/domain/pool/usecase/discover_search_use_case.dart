import 'dart:async';

import 'package:ignix/core/usecase/use_case.dart';
import 'package:ignix/domain/pool/entities/pair_list_item.dart';
import 'package:ignix/domain/pool/repositories/pool_repository.dart';

class DiscoverSearchUseCase extends UseCase<List<PairListItem>, String> {
  final PoolRepository _repository;

  DiscoverSearchUseCase(this._repository);

  @override
  FutureOr<List<PairListItem>> call({required String params}) => _repository.searchDiscoverSearchHistory(params);
}
