import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_update_open_order_tp_sl_request.freezed.dart';
part 'submit_update_open_order_tp_sl_request.g.dart';

@freezed
abstract class SubmitUpdateOpenOrderTpSlRequest with _$SubmitUpdateOpenOrderTpSlRequest {
  @JsonSerializable(includeIfNull: false)
  const factory SubmitUpdateOpenOrderTpSlRequest({
    @JsonKey(name: 'order_id') String? orderId,
    @JsonKey(name: 'tp_price', includeIfNull: false) String? tpPrice,
    @JsonKey(name: 'sl_price', includeIfNull: false) String? slPrice,
    @JsonKey(name: 'price', includeIfNull: false) String? price,
  }) = _SubmitUpdateOpenOrderTpSlRequest;

  factory SubmitUpdateOpenOrderTpSlRequest.fromJson(Map<String, Object?> json) =>
      _$SubmitUpdateOpenOrderTpSlRequestFromJson(json);
}
