import 'package:freezed_annotation/freezed_annotation.dart';

part 'notices_info.freezed.dart';
part 'notices_info.g.dart';

@freezed
abstract class NoticesInfo with _$NoticesInfo {
  const factory NoticesInfo({
    @JsonKey(name: 'list') NoticesItems? items,
  }) = _NoticesInfo;

  factory NoticesInfo.fromJson(Map<String, Object?> json) =>
      _$NoticesInfoFromJson(json);
}

@freezed
abstract class NoticesItems with _$NoticesItems {
  const factory NoticesItems({
    @JsonKey(name: 'billboard') List<Billboard>? billboard,
    @JsonKey(name: 'list_pair') List<ListPair>? listPair,
  }) = _NoticesItems;

  factory NoticesItems.fromJson(Map<String, Object?> json) =>
      _$NoticesItemsFromJson(json);
}

@freezed
abstract class Billboard with _$Billboard {
  const factory Billboard({
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'content') String? content,
  }) = _Billboard;

  factory Billboard.fromJson(Map<String, Object?> json) =>
      _$BillboardFromJson(json);
}

@freezed
abstract class ListPair with _$ListPair {
  const factory ListPair({
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'content') String? content,
  }) = _ListPair;

  factory ListPair.fromJson(Map<String, Object?> json) =>
      _$ListPairFromJson(json);
}

@freezed
abstract class ListPairInfo with _$ListPairInfo {
  const factory ListPairInfo({
    @JsonKey(name: 'pair_id') String? pairId,
    @JsonKey(name: 'pair_name') String? pairName,
    @JsonKey(name: 'pair_logo') String? pairLogo,
  }) = _ListPairInfo;

  factory ListPairInfo.fromJson(Map<String, Object?> json) => _$ListPairInfoFromJson(json);
}

@freezed
abstract class BillboardInfo with _$BillboardInfo {
  const factory BillboardInfo({
    @JsonKey(name: 'text') String? text,
    @JsonKey(name: 'icon') String? icon,
  }) = _BillboardInfo;

  factory BillboardInfo.fromJson(Map<String, Object?> json) => _$BillboardInfoFromJson(json);
}