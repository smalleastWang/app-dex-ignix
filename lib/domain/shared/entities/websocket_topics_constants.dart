sealed class WebSocketTopic {
  String get value;

  factory WebSocketTopic.ticker(dynamic pairID) => TickerTopic(pairID);
}

class AllTickerTopic implements WebSocketTopic {
  AllTickerTopic._();

  static final AllTickerTopic instance = AllTickerTopic._();

  @override
  String get value => 'dex_all_ticker';
}

class PositionTopic implements WebSocketTopic {
  PositionTopic._();

  static final PositionTopic instance = PositionTopic._();

  @override
  String get value => 'dex_position';
}

class OpenOrdersTopic implements WebSocketTopic {
  OpenOrdersTopic._();

  static final OpenOrdersTopic instance = OpenOrdersTopic._();

  @override
  String get value => 'dex_trade';
}

class UserAssetsTopic implements WebSocketTopic {
  UserAssetsTopic._();

  static final UserAssetsTopic instance = UserAssetsTopic._();

  @override
  String get value => 'dex_asset';
}

class PoolTopic implements WebSocketTopic {
  PoolTopic._();

  static final PoolTopic instance = PoolTopic._();

  @override
  String get value => 'pool';
}

class PublicTradeTopic implements WebSocketTopic {
  PublicTradeTopic._();

  static final PublicTradeTopic instance = PublicTradeTopic._();

  @override
  String get value => 'dex_public_trade';
}

class CrossEquityTopic implements WebSocketTopic {
  CrossEquityTopic._();

  static final CrossEquityTopic instance = CrossEquityTopic._();

  @override
  String get value => 'dex_cross_equity';
}

class TickerTopic implements WebSocketTopic {
  static final String prefix = "dex_ticker.";
  final String pairID;

  TickerTopic(this.pairID);

  @override
  String get value => '$prefix$pairID';
}

class TradeFillTopic implements WebSocketTopic {
  TradeFillTopic._();

  static final TradeFillTopic instance = TradeFillTopic._();

  @override
  String get value => 'dex_trade_fill';
}


class OrdersBookTopic implements WebSocketTopic {
  OrdersBookTopic._();

  static final OrdersBookTopic instance = OrdersBookTopic._();

  @override
  String get value => 'order_book';
}