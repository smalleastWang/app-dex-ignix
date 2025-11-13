import 'dart:async';

import 'package:iginx/core/usecase/use_case.dart';
import 'package:iginx/domain/pool/entities/pair_list_item.dart';
import 'package:iginx/domain/pool/repositories/pool_repository.dart';

class DiscoverSearchPopularUseCase extends UseCase<List<PairListItem>, void> {
  final PoolRepository _repository;

  DiscoverSearchPopularUseCase(this._repository);

  @override
  FutureOr<List<PairListItem>> call({required void params}) => _repository.getDiscoverSearchPopularList();
}
