import 'package:ignix/domain/pool/entities/pair_list_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pair_selector_bottom_sheet_state.freezed.dart';

@freezed
abstract class PairSelectorBottomSheetState with _$PairSelectorBottomSheetState {
  const factory PairSelectorBottomSheetState.initialize() = Initialize;

  const factory PairSelectorBottomSheetState.loaded({
    required List<PairListItem> pairs,
    @Default('') String searchTerm,
  }) = Loaded;
}
