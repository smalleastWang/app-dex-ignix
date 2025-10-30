// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_update_open_order_tp_sl_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubmitUpdateOpenOrderTpSlRequest _$SubmitUpdateOpenOrderTpSlRequestFromJson(
        Map<String, dynamic> json) =>
    _SubmitUpdateOpenOrderTpSlRequest(
      orderId: json['order_id'] as String?,
      tpPrice: json['tp_price'] as String?,
      slPrice: json['sl_price'] as String?,
      price: json['price'] as String?,
    );

Map<String, dynamic> _$SubmitUpdateOpenOrderTpSlRequestToJson(
        _SubmitUpdateOpenOrderTpSlRequest instance) =>
    <String, dynamic>{
      if (instance.orderId case final value?) 'order_id': value,
      if (instance.tpPrice case final value?) 'tp_price': value,
      if (instance.slPrice case final value?) 'sl_price': value,
      if (instance.price case final value?) 'price': value,
    };
