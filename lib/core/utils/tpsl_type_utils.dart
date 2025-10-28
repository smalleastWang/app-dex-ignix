enum TpSlType {
  pnl(1),
  price(2);

  final int type;

  const TpSlType(this.type);
}

class TpSlTypeUtils {
  TpSlTypeUtils._();

  static bool isPrice(TpSlType? tpslType) {
    return tpslType == TpSlType.price;
  }

  static bool isPnl(TpSlType? tpslType) {
    return tpslType == TpSlType.pnl;
  }
}
