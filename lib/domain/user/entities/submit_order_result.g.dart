// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_order_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubmitOrderResult _$SubmitOrderResultFromJson(Map<String, dynamic> json) =>
    _SubmitOrderResult(
      requestId: json['request_id'] as String?,
      accountId: json['account_id'] as String?,
      order: json['order'] == null
          ? null
          : Order.fromJson(json['order'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SubmitOrderResultToJson(_SubmitOrderResult instance) =>
    <String, dynamic>{
      'request_id': instance.requestId,
      'account_id': instance.accountId,
      'order': instance.order,
    };

_Order _$OrderFromJson(Map<String, dynamic> json) => _Order(
      id: json['id'] as String?,
      poolId: (json['pool_id'] as num?)?.toInt(),
      pairId: json['pair_id'] as String?,
      coinCode: json['coin_code'] as String?,
      coinName: json['coin_name'] as String?,
      price: json['price'] as String?,
      size: json['size'] as String?,
      vol: json['vol'] as String?,
      leverage: json['leverage'] as String?,
      orderType: json['order_type'] as String?,
      orderWay: (json['order_way'] as num?)?.toInt(),
      marginType: (json['margin_type'] as num?)?.toInt(),
      dualSide: json['dual_side'] as bool?,
      feeMode: (json['fee_mode'] as num?)?.toInt(),
      doneVol: json['done_vol'] as String?,
      dealPrice: json['deal_price'] as String?,
      doneAmount: json['done_amount'] as String?,
      doneSize: json['done_size'] as String?,
      bizCode: (json['biz_code'] as num?)?.toInt(),
      orderStatus: json['order_status'] as String?,
      viewType: json['view_type'] as String?,
      tpPrice: json['tp_price'] as String?,
      slPrice: json['sl_price'] as String?,
      stopPrice: json['stop_price'] as String?,
      updatedAt: json['updated_at'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$OrderToJson(_Order instance) => <String, dynamic>{
      'id': instance.id,
      'pool_id': instance.poolId,
      'pair_id': instance.pairId,
      'coin_code': instance.coinCode,
      'coin_name': instance.coinName,
      'price': instance.price,
      'size': instance.size,
      'vol': instance.vol,
      'leverage': instance.leverage,
      'order_type': instance.orderType,
      'order_way': instance.orderWay,
      'margin_type': instance.marginType,
      'dual_side': instance.dualSide,
      'fee_mode': instance.feeMode,
      'done_vol': instance.doneVol,
      'deal_price': instance.dealPrice,
      'done_amount': instance.doneAmount,
      'done_size': instance.doneSize,
      'biz_code': instance.bizCode,
      'order_status': instance.orderStatus,
      'view_type': instance.viewType,
      'tp_price': instance.tpPrice,
      'sl_price': instance.slPrice,
      'stop_price': instance.stopPrice,
      'updated_at': instance.updatedAt,
      'created_at': instance.createdAt,
    };
