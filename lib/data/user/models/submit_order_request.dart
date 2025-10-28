import 'package:freezed_annotation/freezed_annotation.dart';

part 'submit_order_request.freezed.dart';
part 'submit_order_request.g.dart';

@freezed
abstract class SubmitOpenOrderRequest with _$SubmitOpenOrderRequest {
  @JsonSerializable(includeIfNull: false)
  const factory SubmitOpenOrderRequest({
    @JsonKey(name: 'request_id') required int requestId,
    @JsonKey(name: 'pair_id') required String pairId,
    @JsonKey(name: 'pool_id') required int poolId,
    @JsonKey(name: 'coin_code') required String coinCode,
    @JsonKey(name: 'order_type') required String orderType,
    @JsonKey(name: 'order_way') required int orderWay,
    @JsonKey(name: 'margin_type') required int marginType,
    @JsonKey(name: 'position_mode') required int positionMode,
    @JsonKey(name: 'time_in_force') required String timeInForce,
    @JsonKey(name: 'fee_mode') required int feeMode,
    @JsonKey(name: 'order_mode') required int orderMode,
    // @JsonKey(name: 'referral_code') required String referralCode,
    @JsonKey(name: 'sl_price') String? slPrice,
    @JsonKey(name: 'tp_price') String? tpPrice,
    @JsonKey(name: 'price') String? price,
    @JsonKey(name: 'vol') String? vol,
    @JsonKey(name: 'leverage') int? leverage,
  }) = _SubmitOpenOrderRequest;

  factory SubmitOpenOrderRequest.fromJson(Map<String, Object?> json) => _$SubmitOpenOrderRequestFromJson(json);
}

@freezed
abstract class SubmitMarketPriceCloseOrderRequest with _$SubmitMarketPriceCloseOrderRequest {
  @JsonSerializable(includeIfNull: false)
  const factory SubmitMarketPriceCloseOrderRequest({
    @JsonKey(name: 'request_id') required int requestId,
    @JsonKey(name: 'pair_id') required String pairId,
    @JsonKey(name: 'pool_id') required int poolId,
    @JsonKey(name: 'coin_code') required String coinCode,
    @JsonKey(name: 'order_type') required String orderType,
    @JsonKey(name: 'margin_type') required int marginType,
    @JsonKey(name: 'order_way') required int orderWay,
    @JsonKey(name: 'size') required String size,
    @JsonKey(name: 'position_mode') required int positionMode,
    @JsonKey(name: 'position_id') required String positionId,
  }) = _SubmitMarketPriceCloseOrderRequest;

  factory SubmitMarketPriceCloseOrderRequest.fromJson(Map<String, Object?> json) =>
      _$SubmitMarketPriceCloseOrderRequestFromJson(json);
}

@freezed
abstract class SubmitLimitPriceCloseOrderRequest with _$SubmitLimitPriceCloseOrderRequest {
  @JsonSerializable(includeIfNull: false)
  const factory SubmitLimitPriceCloseOrderRequest({
    @JsonKey(name: 'request_id') required int requestId,
    @JsonKey(name: 'pair_id') required String pairId,
    @JsonKey(name: 'pool_id') required int poolId,
    @JsonKey(name: 'coin_code') required String coinCode,
    @JsonKey(name: 'order_type') required String orderType,
    @JsonKey(name: 'margin_type') required int marginType,
    @JsonKey(name: 'order_way') required int orderWay,
    @JsonKey(name: 'position_mode') required int positionMode,
    @JsonKey(name: 'order_mode') required int orderMode,
    @JsonKey(name: 'price') required String? price,
    @JsonKey(name: 'size') required String size,
  }) = _SubmitLimitPriceCloseOrderRequest;

  factory SubmitLimitPriceCloseOrderRequest.fromJson(Map<String, Object?> json) =>
      _$SubmitLimitPriceCloseOrderRequestFromJson(json);
}
