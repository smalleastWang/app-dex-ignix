import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/core/utils/order_mode_utils.dart';
import 'package:flutter/cupertino.dart';

enum TransactionType {
  flatFee(1),
  pnl(2),
  margin(3),
  fundingFee(6),
  sharePnl(28),
  addMargin(30), // 交易者添加保证金
  removeMargin(31), // 交易者移除保证金
  slFee(32), // 交易者止损单收取手续费
  addVoucher(34), // 体验金充值
  slippageFee(39),
  liquidationFee(40); // 爆仓费

  final int type;

  const TransactionType(this.type);
}

class TransactionTypeUtils {
  TransactionTypeUtils._();

  static bool isValid(int? transactionType) {
    if (transactionType == null) return false;
    return transactionType == TransactionType.flatFee.type ||
        transactionType == TransactionType.margin.type ||
        transactionType == TransactionType.fundingFee.type ||
        transactionType == TransactionType.sharePnl.type ||
        transactionType == TransactionType.pnl.type ||
        transactionType == TransactionType.addMargin.type ||
        transactionType == TransactionType.slFee.type ||
        transactionType == TransactionType.removeMargin.type ||
        transactionType == TransactionType.addVoucher.type ||
        transactionType == TransactionType.slippageFee.type;
  }

  static TransactionType convert(int? transactionType) {
    if (transactionType == TransactionType.flatFee.type) {
      return TransactionType.flatFee;
    } else if (transactionType == TransactionType.margin.type) {
      return TransactionType.margin;
    } else if (transactionType == TransactionType.fundingFee.type) {
      return TransactionType.fundingFee;
    } else if (transactionType == TransactionType.sharePnl.type) {
      return TransactionType.sharePnl;
    } else if (transactionType == TransactionType.pnl.type) {
      return TransactionType.pnl;
    } else if (transactionType == TransactionType.addMargin.type) {
      return TransactionType.addMargin;
    } else if (transactionType == TransactionType.slFee.type) {
      return TransactionType.slFee;
    } else if (transactionType == TransactionType.removeMargin.type) {
      return TransactionType.removeMargin;
    } else if (transactionType == TransactionType.addVoucher.type) {
      return TransactionType.addVoucher;
    } else if (transactionType == TransactionType.slippageFee.type) {
      return TransactionType.slippageFee;
    } else if (transactionType == TransactionType.liquidationFee.type) {
      return TransactionType.liquidationFee;
    } else {
      throw Exception("No match type for position type, $transactionType");
    }
  }

  static String getTextForType(BuildContext context, TransactionType transactionType, int? orderMode) {
    switch (transactionType) {
      case TransactionType.flatFee:
        return context.text.transaction_type_flat_fee;
      case TransactionType.margin:
        return context.text.transaction_type_margin;
      case TransactionType.fundingFee:
        return context.text.transaction_type_funding_fee;
      case TransactionType.sharePnl:
        return context.text.transaction_type_share_pnl;
      case TransactionType.pnl:
        if (OrderModeUtils.isLiquidate(OrderModeUtils.convert(orderMode))) {
          return "${context.text.transaction_type_pnl}(${OrderModeUtils.getTextForMode(context, OrderModeUtils.convert(orderMode))})";
        }
        return context.text.transaction_type_pnl;
      case TransactionType.addMargin:
        return context.text.transaction_type_add_margin;
      case TransactionType.slFee:
        return context.text.transaction_type_sl_fee;
      case TransactionType.removeMargin:
        return context.text.transaction_type_remove_margin;
      case TransactionType.addVoucher:
        return context.text.transaction_type_add_voucher;
      case TransactionType.slippageFee:
        return context.text.transaction_type_slippage_fee;
      case TransactionType.liquidationFee:
        return context.text.transaction_type_liquidation_fee;
    }
  }
}
