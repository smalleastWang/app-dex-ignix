import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_update_position_tp_sl_request.freezed.dart';
part 'submit_update_position_tp_sl_request.g.dart';

@freezed
abstract class SubmitUpdatePositionTpSlRequest with _$SubmitUpdatePositionTpSlRequest {
  @JsonSerializable(includeIfNull: false)
  const factory SubmitUpdatePositionTpSlRequest({
    @JsonKey(name: 'position_id') String? positionId,
    @JsonKey(name: 'tp_price') String? tpPrice,
    @JsonKey(name: 'sl_price') String? slPrice,
    @JsonKey(name: 'size') String? size,
    @JsonKey(name: 'price') @Default("0") String? price,
    @JsonKey(name: 'vol') @Default("0") String? vol,
  }) = _SubmitUpdatePositionTpSlRequest;

  factory SubmitUpdatePositionTpSlRequest.fromJson(Map<String, Object?> json) =>
      _$SubmitUpdatePositionTpSlRequestFromJson(json);
}
