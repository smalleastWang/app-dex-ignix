import 'package:ignix/domain/pool/entities/pair_list_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'discover_search_state.freezed.dart';

@freezed
abstract class DiscoverSearchState with _$DiscoverSearchState {
  const factory DiscoverSearchState({
    @Default(false) bool hasEdit,
    @Default([]) List<String> historys,
    @Default([]) List<PairListItem> populars,
    @Default("") String failureMessage,
  }) = _DiscoverSearchState;
}
