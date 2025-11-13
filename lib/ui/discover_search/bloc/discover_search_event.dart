import 'package:iginx/domain/pool/entities/pair_list_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'discover_search_event.freezed.dart';

@freezed
class DiscoverSearchEvent with _$DiscoverSearchEvent {
  const factory DiscoverSearchEvent.editStatus({required bool hasEdit}) = EditStatus;

  const factory DiscoverSearchEvent.search(String key) = Search;

  const factory DiscoverSearchEvent.loadHistory() = LoadHistory;

  const factory DiscoverSearchEvent.deleteHistory() = DeleteHistory;

  const factory DiscoverSearchEvent.reportPairClick(String pairId) = ReportPairClick;


  const factory DiscoverSearchEvent.popularsUpdated(List<PairListItem> pairs) = PopularsUpdated;
}
