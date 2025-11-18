import 'package:ignix/domain/pool/entities/pair_list_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pair_selector_bottom_sheet_event.freezed.dart';

@freezed
abstract class PairSelectorBottomSheetEvent with _$PairSelectorBottomSheetEvent {
  const factory PairSelectorBottomSheetEvent.initialized() = Initialized;

  const factory PairSelectorBottomSheetEvent.pairsUpdated(List<PairListItem> pairs) = PairsUpdated;

  const factory PairSelectorBottomSheetEvent.searchTermChanged(String searchTerm) = SearchTermChanged;
}
