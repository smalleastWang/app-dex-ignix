import 'package:freezed_annotation/freezed_annotation.dart';

part 'pair_list_item.freezed.dart';
part 'pair_list_item.g.dart';

@freezed
abstract class PairListItem with _$PairListItem {
  const factory PairListItem({
    @JsonKey(name: 'pair_id') String? pairId,
    @JsonKey(name: 'base_token') String? baseToken,
    @JsonKey(name: 'quote_token') String? quoteToken,
    @JsonKey(name: 'base_token_logo') String? baseTokenLogo,
    @JsonKey(name: 'base_token_name') String? baseTokenName,
    @JsonKey(name: 'volume_24h') String? volume24h,
    @JsonKey(name: 'price') String? price,
    @JsonKey(name: 'c') String? c,
    @JsonKey(name: 'max_leverage') int? maxLeverage,
    @JsonKey(name: 'avg_order_book_fee') String? avgOrderBookFee,
    @JsonKey(name: 'funding_fee_interval') int? fundingFeeInterval,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'ff') @Default("0") String? ff, // udpate in ticker heartbeat
  }) = _PairListItem;

  factory PairListItem.fromJson(Map<String, Object?> json) => _$PairListItemFromJson(json);
}
