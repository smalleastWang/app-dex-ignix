import 'package:freezed_annotation/freezed_annotation.dart';

part 'page_params.freezed.dart';
part 'page_params.g.dart';

@freezed
abstract class PageParams with _$PageParams {
  const factory PageParams({
    @JsonKey(name: 'page_number') @Default(1) int pageNumber,
    @JsonKey(name: 'page_size') @Default(10) int pageSize,
  }) = _PageParams;

  factory PageParams.fromJson(Map<String, Object?> json) => _$PageParamsFromJson(json);
}
