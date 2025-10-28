import 'dart:async';

import 'package:Surf/core/usecase/use_case.dart';
import 'package:Surf/domain/pool/entities/pair_list_item.dart';
import 'package:Surf/domain/pool/repositories/pool_repository.dart';

class DiscoverSearchUseCase extends UseCase<List<PairListItem>, String> {
  final PoolRepository _repository;

  DiscoverSearchUseCase(this._repository);

  @override
  FutureOr<List<PairListItem>> call({required String params}) => _repository.searchDiscoverSearchHistory(params);
}
