import 'package:iginx/core/extensions/string_ext.dart';
import 'package:iginx/core/utils/number_utils.dart';
import 'package:iginx/core/utils/order_type_utils.dart';
import 'package:iginx/ui/trade/bloc/trade_state.dart';

class Checker {
  Checker._();

  static bool checkSubmitOpenLongOrCloseLongButtonEnable(bool isOpenMode, TradeState state) {
    if (isOpenMode) {
      if (NumberUtils.isZero(state.userEnterOrderParams?.collateralAmountOfU)) {
        return false;
      }

      if (NumberUtils.compareStringNumbers(
            state.userEnterOrderParams?.collateralCoin?.balanceOfU ?? "0",
            state.userEnterOrderParams?.collateralAmountOfU ?? "0",
          ) !=
          CompareResult.greater) {
        return false;
      }

      if (OrderTypeUtils.isMarket(state.userEnterOrderParams?.orderType)) {
        return true;
      } else if (OrderTypeUtils.isLimit(state.userEnterOrderParams?.orderType)) {
        return !(state.userEnterOrderParams?.limitOrderPrice ?? "").isNullOrEmpty();
      }
    } else {
      return state.calculatedOrderParams?.closeOrderParams?.hasLongPosition ?? false;
    }
    return false;
  }

  static bool checkSubmitOpenShortOrCloseShortButtonEnable(bool isOpenMode, TradeState state) {
    if (isOpenMode) {
      if (NumberUtils.isZero(state.userEnterOrderParams?.collateralAmountOfU ?? "0")) {
        return false;
      }

      if (NumberUtils.compareStringNumbers(
            state.userEnterOrderParams?.collateralCoin?.balanceOfU ?? "0",
            state.userEnterOrderParams?.collateralAmountOfU ?? "0",
          ) !=
          CompareResult.greater) {
        return false;
      }

      if (OrderTypeUtils.isMarket(state.userEnterOrderParams?.orderType)) {
        return true;
      } else if (OrderTypeUtils.isLimit(state.userEnterOrderParams?.orderType)) {
        return !(state.userEnterOrderParams?.limitOrderPrice ?? "").isNullOrEmpty();
      }
    } else {
      return state.calculatedOrderParams?.closeOrderParams?.hasShortPosition ?? false;
    }
    return false;
  }
}
