import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscribe_params.freezed.dart';
part 'subscribe_params.g.dart';

@freezed
abstract class SubscribeParams with _$SubscribeParams {
  const factory SubscribeParams({
    @JsonKey(name: 'arg') String? arg,
    @JsonKey(name: 'pair_id') String? pairId,
  }) = _SubscribeParams;

  factory SubscribeParams.fromJson(Map<String, Object?> json) => _$SubscribeParamsFromJson(json);
}
