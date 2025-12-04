class Constants {
  Constants._();
}

class PreferenceKeys {
  PreferenceKeys._();
  /// 调试抓包用
  static const String proxyUrl = "proxy_url";
  static const String isUseProxy = "is_use_proxy";

  static const String hasNetworkPermission = "has_network_permission";
  static const String hasAccept = "has_accept";
  static const String authToken = "auth_token";
  static const String themeMode = "theme_mode";
  static const String hasSeenWelcome = "has_seen_welcome";

  static const String accountInfo = "account_info";
  static const String accountId = "account_id";

  static const String poolPair = "pool_pair";
  static const String poolPairFavorite = "pool_pair_favorite";
  static const String discoverHistory = "discover_history";
  static const String profileHistory = "profile_history";

  static const String settingsNotificationPositionStatus = "settings_notification_position_status";
  static const String settingsNotificationNewListing = "settings_notification_new_listing";
  static const String settingsPreferenceColorPreference = "settings_preference_k_line_color";
  static const String settingsPreferenceLanguage = "settings_preference_language";
  static const String settingsNetworkLine = "settings_network_line";
  static const String settingsPreferenceTheme = "settings_preference_theme";
  static const String settingsNetworkLatencyReminder = "settings_network_latency_reminder";

  static const String kLineGranularity = "k_line_granularity";
  static const String kLineMainIndicator = "k_line_main_indicator";
  static const String kLineSubIndicator = "k_line_sub_indicator";
  static const String kLineCandlestickStyle = "k_line_candlestick_style";

  static const String userSelectedCollateralCoin = "user_selected_collateral_coin";
  static const String userSelectedPairId = "user_selected_pair_id";
  static const String userSelectedLeverage = "user_selected_leverage";
  static const String userSelectedOrderType = "user_selected_order_type";
  static const String userSelectedOpenOrderType = "user_selected_open_order_type";
  static const String userSelectedPositionMode = "user_selected_position_mode";
  static const String userSelectedPositionType = "user_selected_position_type";
  static const String userSelectedFeeMode = "user_selected_fee_mode";
  static const String userSelectedCollateralAmount = "user_selected_collateral_amount";

  static const String showOrderConfirm = "show_order_confirm";
  static const String isUseAutoSwitchToMaxLeverage = "is_use_auto_switch_to_max_leverage";
  static const String isMaxLeverageChangeAlert = "is_max_leverage_change_alert";
  static const String isInnovationConfirmAlert = "is_innovation_confirm_alert";
  static const String isInnovationConfirmAlertWithPairId = "is_innovation_confirm_alert_with_parir_id";
}

class DecimalConfigConstants {
  DecimalConfigConstants._();

  static const int defaultBalanceDecimal = 2;
  static const int defaultPriceDecimal = 2;
}

class TradeConfigConstants {
  TradeConfigConstants._();

  static const String defaultBtcUsdtPairId = "6";

  static const minBufferRate = "0.002";

  static const tpLongBufferRate = '1.001';
  static const tpShortBufferRate = '0.999';
  static const slLongBufferRate = '0.998';
  static const slShortBufferRate = '1.002';

  static const defaultLeverage = "100";

  static const defaultCollateralAmountOfU = "1";

  // 为 /public/trading/configs 接口内容兜底
  static const defaultProfitShareThreshold = "0.03";
}

class CoinCodeConstants {
  CoinCodeConstants._();

  static const usdt = '1';
  static const usdt_name = "USDT";

  static const usdc = '2';

  static const String usdtVouchersCoinCode = "10001";
  static const String usdtTrialBonusCoinCode = "10002";
}

class ApiResponseErrorCode {
  ApiResponseErrorCode._();

  static const invalidToken = "104";
}
