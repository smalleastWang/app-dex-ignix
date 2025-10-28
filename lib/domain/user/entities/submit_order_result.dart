import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_order_result.freezed.dart';
part 'submit_order_result.g.dart';

@freezed
abstract class SubmitOrderResult with _$SubmitOrderResult {
  const factory SubmitOrderResult({
    @JsonKey(name: 'request_id') String? requestId,
    @JsonKey(name: 'account_id') String? accountId,
    @JsonKey(name: 'order') Order? order,
  }) = _SubmitOrderResult;

  factory SubmitOrderResult.fromJson(Map<String, Object?> json) => _$SubmitOrderResultFromJson(json);
}

@freezed
abstract class Order with _$Order {
  const factory Order({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'pool_id') int? poolId,
    @JsonKey(name: 'pair_id') String? pairId,
    @JsonKey(name: 'coin_code') String? coinCode,
    @JsonKey(name: 'coin_name') String? coinName,
    @JsonKey(name: 'price') String? price,
    @JsonKey(name: 'size') String? size,
    @JsonKey(name: 'vol') String? vol,
    @JsonKey(name: 'leverage') String? leverage,
    @JsonKey(name: 'order_type') String? orderType,
    @JsonKey(name: 'order_way') int? orderWay,
    @JsonKey(name: 'margin_type') int? marginType,
    @JsonKey(name: 'dual_side') bool? dualSide,
    @JsonKey(name: 'fee_mode') int? feeMode,
    @JsonKey(name: 'done_vol') String? doneVol,
    @JsonKey(name: 'deal_price') String? dealPrice,
    @JsonKey(name: 'done_amount') String? doneAmount,
    @JsonKey(name: 'done_size') String? doneSize,
    @JsonKey(name: 'biz_code') int? bizCode,
    @JsonKey(name: 'order_status') String? orderStatus,
    @JsonKey(name: 'view_type') String? viewType,
    @JsonKey(name: 'tp_price') String? tpPrice,
    @JsonKey(name: 'sl_price') String? slPrice,
    @JsonKey(name: 'stop_price') String? stopPrice,
    @JsonKey(name: 'updated_at') String? updatedAt,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _Order;

  factory Order.fromJson(Map<String, Object?> json) => _$OrderFromJson(json);
}
