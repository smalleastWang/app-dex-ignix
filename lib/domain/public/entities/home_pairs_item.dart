import 'package:freezed_annotation/freezed_annotation.dart';
part 'home_pairs_item.freezed.dart';
part 'home_pairs_item.g.dart';

@freezed
abstract class HomePairsItem with _$HomePairsItem {
  const factory HomePairsItem({
    @JsonKey(name: 'pair_id') String? pairId,
    @JsonKey(name: 'pair_name') String? pairName,
    @JsonKey(name: 'base_token') String? baseToken,
    @JsonKey(name: 'last_price') String? lastPrice,
    @JsonKey(name: 'change_24_h') String? change24H,
    @JsonKey(name: 'chart_points') List<String>? chartPoints,
  }) = _HomePairsItem;

  factory HomePairsItem.fromJson(Map<String, Object?> json) =>
      _$HomePairsItemFromJson(json);
}
