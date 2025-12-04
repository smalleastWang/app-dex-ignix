import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/network/socket/websocket_manager_v1.dart';
import 'package:ignix/data/transfer/sources/transfer_api_service.dart';
import 'package:ignix/domain/market/usecase/get_k_line_data_use_case.dart';
import 'package:ignix/domain/pool/usecase/click_search_pair_use_case.dart';
import 'package:ignix/domain/pool/usecase/discover_search_history_delete_use_case.dart';
import 'package:ignix/domain/pool/usecase/discover_search_history_get_use_case.dart';
import 'package:ignix/domain/pool/usecase/discover_search_history_save_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_collateral_list_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_innovation_confirm_alert_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_pair_config_use_case.dart';
import 'package:ignix/domain/pool/usecase/profile_search_history_delete_use_case.dart';
import 'package:ignix/domain/pool/usecase/profile_search_history_get_use_case.dart';
import 'package:ignix/domain/pool/usecase/profile_search_history_save_use_case.dart';
import 'package:ignix/domain/pool/usecase/set_innovation_confirm_alert_use_case.dart';
import 'package:ignix/domain/public/usecase/get_app_info_use_case.dart';
import 'package:ignix/domain/public/usecase/get_daily_status_use_case.dart';
import 'package:ignix/domain/public/usecase/get_home_pairs_use_case.dart';
import 'package:ignix/domain/public/usecase/get_notice_use_case.dart';
import 'package:ignix/domain/public/usecase/get_pair_profit_use_case.dart';
import 'package:ignix/domain/public/usecase/get_platform_status_use_case.dart';
import 'package:ignix/domain/public/usecase/get_rank_account_use_case.dart';
import 'package:ignix/domain/public/usecase/get_rank_contest_use_case.dart';
import 'package:ignix/domain/public/usecase/get_rank_position_use_case.dart';
import 'package:ignix/domain/public/usecase/get_rank_rebate_use_case.dart';
import 'package:ignix/domain/settings/usecase/delete_account_related_use_case.dart';
import 'package:ignix/domain/settings/usecase/get_account_related_use_case.dart';
import 'package:ignix/domain/settings/usecase/get_color_preference_use_case.dart';
import 'package:ignix/domain/settings/usecase/get_language_use_case.dart';
import 'package:ignix/domain/settings/usecase/get_network_latency_reminder_status_use_case.dart';
import 'package:ignix/domain/settings/usecase/get_network_line_use_case.dart';
import 'package:ignix/domain/settings/usecase/get_new_listing_use_case.dart';
import 'package:ignix/domain/settings/usecase/get_position_status_use_case.dart';
import 'package:ignix/domain/settings/usecase/save_network_latency_reminder_state_use_case.dart';
import 'package:ignix/domain/settings/usecase/set_color_preference_use_case.dart';
import 'package:ignix/domain/settings/usecase/set_language_use_case.dart';
import 'package:ignix/domain/settings/usecase/set_network_line_use_case.dart';
import 'package:ignix/domain/settings/usecase/set_new_listing_use_case.dart';
import 'package:ignix/domain/settings/usecase/set_position_status_use_case.dart';
import 'package:ignix/domain/shared/usecase/refresh_websocket_user_token_use_case.dart';
import 'package:ignix/domain/shared/usecase/subscribe_ticker_cancel_other_ticker_use_case.dart';
import 'package:ignix/domain/shared/usecase/subscribe_ticker_no_cancel_other_ticker_use_case.dart';
import 'package:ignix/domain/transfer/usecase/deposit_submit_use_case.dart';
import 'package:ignix/domain/transfer/usecase/get_coin_chain_list_use_case.dart';
import 'package:ignix/domain/transfer/usecase/get_withdraw_param_use_case.dart';
import 'package:ignix/domain/transfer/usecase/withdraw_submit_internal_use_case.dart';
import 'package:ignix/domain/transfer/usecase/withdraw_submit_use_case.dart';
import 'package:ignix/domain/user/usecase/apply_for_login_use_case.dart';
import 'package:ignix/domain/user/usecase/cancel_order_use_case.dart';
import 'package:ignix/domain/user/usecase/change_pair_fav_state_use_case.dart';
import 'package:ignix/domain/user/usecase/get_assets_record_by_actions_use_case.dart';
import 'package:ignix/domain/user/usecase/get_assets_record_use_case.dart';
import 'package:ignix/domain/user/usecase/get_campaign_conf_use_case.dart';
import 'package:ignix/domain/user/usecase/get_campaign_user_use_case.dart';
import 'package:ignix/domain/user/usecase/get_invitee_list_use_case.dart';
import 'package:ignix/domain/user/usecase/get_k_line_candlestick_style_use_case.dart';
import 'package:ignix/domain/user/usecase/get_k_line_granularity_use_case.dart';
import 'package:ignix/domain/user/usecase/get_k_line_main_indicator_use_case.dart';
import 'package:ignix/domain/user/usecase/get_k_line_sub_indicator_use_case.dart';
import 'package:ignix/domain/user/usecase/get_max_leverage_change_alert_use_case.dart';
import 'package:ignix/domain/user/usecase/get_pair_fav_state_use_case.dart';
import 'package:ignix/domain/user/usecase/get_position_history_use_case.dart';
import 'package:ignix/domain/user/usecase/get_qr_status_use_case.dart';
import 'package:ignix/domain/user/usecase/get_rebate_info_use_case.dart';
import 'package:ignix/domain/user/usecase/get_rebate_list_use_case.dart';
import 'package:ignix/domain/user/usecase/get_open_order_confirm_use_case.dart';
import 'package:ignix/domain/user/usecase/get_theme_use_case.dart';
import 'package:ignix/domain/user/usecase/get_trade_history_use_case.dart';
import 'package:ignix/domain/user/usecase/get_transaction_history_use_case.dart';
import 'package:ignix/domain/user/usecase/get_use_auto_switch_to_max_leverage_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_assets_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_collateral_amount_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_collateral_coin_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_fee_mode_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_innovation_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_leverage_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_open_order_type_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_order_type_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_pair_id_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_position_mode_use_case.dart';
import 'package:ignix/domain/user/usecase/get_user_selected_position_type_use_case.dart';
import 'package:ignix/domain/user/usecase/is_login_use_case.dart';
import 'package:ignix/domain/user/usecase/login_fixed_code_use_case.dart';
import 'package:ignix/domain/user/usecase/login_use_case.dart';
import 'package:ignix/domain/user/usecase/logout_use_case.dart';
import 'package:ignix/domain/user/usecase/nonce_for_login_use_case.dart';
import 'package:ignix/domain/user/usecase/reverse_order_use_case.dart';
import 'package:ignix/domain/user/usecase/save_has_seen_welcome_use_case.dart';
import 'package:ignix/domain/user/usecase/save_k_line_candlestick_style_use_case.dart';
import 'package:ignix/domain/user/usecase/save_k_line_granularity_use_case.dart';
import 'package:ignix/domain/user/usecase/save_k_line_main_indicator_use_case.dart';
import 'package:ignix/domain/user/usecase/save_k_line_sub_indicator_use_case.dart';
import 'package:ignix/domain/user/usecase/save_max_leverage_change_alert_use_case.dart';
import 'package:ignix/domain/user/usecase/save_new_theme_use_case.dart';
import 'package:ignix/domain/user/usecase/save_show_order_confirm_use_case.dart';
import 'package:ignix/domain/user/usecase/save_use_auto_switch_to_max_leverage_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_collateral_amount_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_collateral_coin_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_fee_mode_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_innovation_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_leverage_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_open_order_type_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_order_type_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_pair_id_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_position_mode_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_selected_position_type_use_case.dart';
import 'package:ignix/domain/user/usecase/save_user_token_use_case.dart';
import 'package:ignix/domain/user/usecase/send_email_verification_code_use_case.dart';
import 'package:ignix/domain/user/usecase/set_referral_code_use_case.dart';
import 'package:ignix/domain/user/usecase/submit_limit_price_close_order_use_case.dart';
import 'package:ignix/domain/user/usecase/submit_market_price_close_order_use_case.dart';
import 'package:ignix/domain/user/usecase/submit_open_order_use_case.dart';
import 'package:ignix/domain/user/usecase/submit_quick_survey_use_case.dart';
import 'package:ignix/domain/user/usecase/submit_update_open_order_tpsl_use_case.dart';
import 'package:ignix/domain/user/usecase/submit_update_position_collateral_use_case.dart';
import 'package:ignix/domain/user/usecase/submit_update_position_tpsl_use_case.dart';
import 'package:ignix/domain/user/usecase/update_user_name_use_case.dart';
import 'package:ignix/domain/user/usecase/verify_email_code_use_case.dart';
import 'package:ignix/service/account_cross_equity_service.dart';
import 'package:ignix/service/account_position_service.dart';
import 'package:ignix/service/account_trade_service.dart';
import 'package:ignix/service/coin_service.dart';
import 'package:ignix/service/decimal_config_service.dart';
import 'package:ignix/service/favorite_service.dart';
import 'package:ignix/service/innovation_service.dart';
import 'package:ignix/service/meme_service.dart';
import 'package:ignix/service/new_listing_service.dart';
import 'package:ignix/service/pair_service.dart';
import 'package:ignix/service/trade_fill_service.dart';
import 'package:ignix/service/trading_config_service.dart';
import 'package:ignix/service/user_assets_service.dart';
import 'package:ignix/service/websocket_dispatch_service.dart';
import 'package:ignix/service/websocket_dispatch_service_v1.dart';
import 'package:ignix/ui/campaign/bloc/campaign_bloc.dart';
import 'package:ignix/ui/common/bloc/auth/auth_bloc.dart';
import 'package:ignix/ui/common/bloc/network_latency/network_latency_bloc.dart';
import 'package:ignix/ui/common/themes/theme/theme_bloc.dart';
import 'package:ignix/ui/common/widgets/loading/bloc/loading_bloc.dart';
import 'package:ignix/ui/debug/bloc/proxy_talker_bloc.dart';
import 'package:ignix/ui/discover/bloc/discover/discover_bloc.dart';
import 'package:ignix/ui/trade/bloc/innovation/innovation_bloc.dart';
import 'package:ignix/ui/discover/bloc/public_trade/public_trade_bloc.dart';
import 'package:ignix/ui/discover_search/bloc/discover_search_bloc.dart';
import 'package:ignix/ui/leaderboard/bloc/leaderboard_bloc.dart';
import 'package:ignix/ui/link_desktop_wallet/bloc/link_desktop_wallet_bloc.dart';
import 'package:ignix/ui/login_with_enter_email/bloc/login_with_enter_email_bloc.dart';
import 'package:ignix/ui/login_with_verify_email_code/bloc/login_count_down_bloc.dart';
import 'package:ignix/ui/login_with_verify_email_code/bloc/login_with_verify_email_code_bloc.dart';
import 'package:ignix/ui/profile/bloc/profile_bloc.dart';
import 'package:ignix/ui/profile_deposit/bloc/profile_deposit_bloc.dart';
import 'package:ignix/ui/profile_history/bloc/profile_history_bloc.dart';
import 'package:ignix/ui/profile_search/bloc/profile_search_bloc.dart';
import 'package:ignix/ui/profile_withdraw/bloc/base/profile_withdraw_bloc.dart';
import 'package:ignix/ui/profile_withdraw/bloc/data/profile_withdraw_data_bloc.dart';
import 'package:ignix/ui/profile_withdraw_internal/bloc/profile_withdraw_internal_bloc.dart';
import 'package:ignix/ui/profile_withdraw_qr/bloc/profile_withdraw_qr_bloc.dart';
import 'package:ignix/ui/quick_survey/bloc/quick_survey_bloc.dart';
import 'package:ignix/ui/record_position_history/bloc/position_history_bloc.dart';
import 'package:ignix/ui/record_transaction_history/bloc/transaction_history_bloc.dart';
import 'package:ignix/ui/recorde_trade_history/bloc/trade_history_bloc.dart';
import 'package:ignix/ui/referrals/bloc/referrals_bloc.dart';
import 'package:ignix/ui/settings/bloc/settings_bloc.dart';
import 'package:ignix/ui/settings_about_us/bloc/settings_about_us_bloc.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:ignix/ui/settings_notification/bloc/settings_notification_bloc.dart';
import 'package:ignix/ui/settings_preference/bloc/color_preference/color_preference_bloc.dart';
import 'package:ignix/ui/settings_preference/bloc/language/language_bloc.dart';
import 'package:ignix/ui/settings_security/bloc/settings_security_bloc.dart';
import 'package:ignix/ui/stats/bloc/stats_bloc.dart';
import 'package:ignix/ui/trade/bloc/trade_bloc.dart';
import 'package:ignix/ui/trade/bottomsheet/close_order_confirm/close_order_confirm_bloc.dart';
import 'package:ignix/ui/trade/bottomsheet/pair_selector/bloc/pair_selector_bottom_sheet_bloc.dart';
import 'package:ignix/ui/trade/bottomsheet/reverse_order_confirm/reverse_order_confirm_bloc.dart';
import 'package:ignix/ui/trade/order_book/bloc/order_book_bloc.dart';
import 'package:ignix/ui/trade_active_position/bloc/active_position_bloc.dart';
import 'package:ignix/ui/trade_active_position/bottomsheet/position_details/position_detail_bloc.dart';
import 'package:ignix/ui/trade_open_order/bloc/open_order_bloc.dart';
import 'package:ignix/ui/trade_open_order/bottomsheet/open_oder_details/open_order_detail_bloc.dart';
import 'package:ignix/ui/webview/bloc/webview_bloc.dart';
import 'package:ignix/ui/welcome/bloc/welcome_bloc.dart';

class BLoCModule {
  static Future<void> configureBLoCModuleInjection() async {
    // Bloc.observer = SurfTalkerWrapper.talkerBlocLogger;

    getIt.registerFactory(
      () => ThemeBloc(
        getIt<GetThemeUseCase>(),
        getIt<SaveNewThemeUseCase>(),
      ),
    );

    getIt.registerFactory(() => LoadingBloc());
    
    getIt.registerSingleton<ProxyTalkerBloc>(ProxyTalkerBloc());

    getIt.registerFactory(() => WelcomeBloc(
          getIt<NonceForLoginUseCase>(),
          getIt<LoginUseCase>(),
          getIt<SaveUserTokenUseCase>(),
          getIt<SaveHasSeenWelcomeUseCase>(),
        ));

    getIt.registerFactory(() => LoginWithEnterEmailBloc(
          getIt<SendEmailVerificationCodeUseCase>(),
        ));

    getIt.registerFactory(
      () => LoginWithVerifyEmailCodeBloc(
        getIt<SendEmailVerificationCodeUseCase>(),
        getIt<VerifyEmailCodeUseCase>(),
        getIt<LoginUseCase>(),
        getIt<LoginFixedCodeUseCase>(),
        getIt<SaveUserTokenUseCase>(),
        getIt<SaveHasSeenWelcomeUseCase>(),
      ),
    );

    getIt.registerFactory(
      () => LinkDesktopWalletBloc(
        getIt<ApplyForLoginUseCase>(),
        getIt<GetQrstatusUseCase>(),
        getIt<SaveUserTokenUseCase>(),
        getIt<SaveHasSeenWelcomeUseCase>(),
        getIt<RefreshWebsocketUserTokenUseCase>(),
      ),
    );

    getIt.registerFactory(
      () => LoginCountDownBloc(),
    );

    getIt.registerSingleton<AuthBloc>(AuthBloc(getIt<IsLoginUseCase>()));

    getIt.registerFactory(() => DiscoverBloc(
          getIt<GetNoticeUseCase>(),
          getIt<GetHomePairsUseCase>(),
          getIt<GetInnovationConfirmAlertUseCase>(),
          getIt<SetInnovationConfirmAlertUseCase>(),
          getIt<GetCampaignConfUseCase>(),
          getIt<PairService>(),
          getIt<FavoriteService>(),
          getIt<NewListingsService>(),
          getIt<MemeService>(),
          getIt<InnovationService>(),
        ));

    getIt.registerFactory(() => PublicTradeBloc());

    getIt.registerFactory(() => DiscoverSearchBloc(
          getIt<DiscoverSearchHistorySaveUseCase>(),
          getIt<DiscoverSearchHistoryDeleteUseCase>(),
          getIt<DiscoverSearchHistoryGetUseCase>(),
          getIt<ClickSearchPairUseCase>(),
        ));

    getIt.registerFactory(() => StatsBloc(
          getIt<GetDailyStatusUseCase>(),
          getIt<GetPlatformStatusUseCase>(),
          getIt<GetPairProfitUseCase>(),
        ));

    getIt.registerFactory(() => LeaderboardBloc(
          getIt<GetRankRebateUseCase>(),
          getIt<GetRankPositionUseCase>(),
          getIt<GetRankAccountUseCase>(),
          getIt<GetRankContestUseCase>(),
        ));

    getIt.registerFactory(() => ProfileBloc(
          getIt<AccountPositionService>(),
          getIt<PairService>(),
          getIt<TradingConfigService>(),
        ));

    getIt.registerFactory(() => ProfileHistoryBloc(
          getIt<GetAssetsRecordByActionsUseCase>(),
          getIt<GetAssetsRecordUseCase>(),
        ));

    getIt.registerFactory(() => ProfileSearchBloc(
          getIt<ProfileSearchHistorySaveUseCase>(),
          getIt<ProfileSearchHistoryDeleteUseCase>(),
          getIt<ProfileSearchHistoryGetUseCase>(),
        ));

    getIt.registerFactory(() => ProfileDepositBloc(
          getIt<GetCoinChainListUseCase>(),
          getIt<DepositSubmitUseCase>(),
        ));

    getIt.registerFactory(() => ProfileWithdrawBloc(
          getIt<GetWithdrawParamUseCase>(),
          getIt<WithdrawSubmitUseCase>(),
        ));

    getIt.registerFactory(() => ProfileWithdrawDataBloc(
          getIt<GetCoinChainListUseCase>(),
        ));

    getIt.registerFactory(() => ProfileWithdrawInternalBloc(
          getIt<GetWithdrawParamUseCase>(),
          getIt<WithdrawSubmitInternalUseCase>(),
        ));

    getIt.registerFactory(() => ProfileWithdrawQrBloc());

    getIt.registerFactory(() => SettingsBloc(
          getIt<LogoutUseCase>(),
          getIt<UpdateUserNameUseCase>(),
          getIt<SaveHasSeenWelcomeUseCase>(),
        ));

    getIt.registerSingleton(NetworkLineBloc(
      getIt<GetNetworkLineUseCase>(),
      getIt<SetNetworkLineUseCase>(),
    ));

    getIt.registerFactory(() => SettingsAboutUsBloc(
          getIt<GetAppInfoUseCase>(),
        ));

    getIt.registerFactory(() => SettingsNotificationBloc(
          getIt<GetPositionStatusUseCase>(),
          getIt<SetPositionStatusUseCase>(),
          getIt<GetNewListingUseCase>(),
          getIt<SetNewListingUseCase>(),
        ));

    getIt.registerFactory(() => LanguageBloc(
          getIt<GetLanguageCodeUseCase>(),
          getIt<SetLanguageCodeUseCase>(),
        ));

    getIt.registerFactory(() => ColorPreferenceBloc(
          getIt<GetColorPreferenceUseCase>(),
          getIt<SetColorPreferenceUseCase>(),
        ));

    getIt.registerFactory(() => SettingsSecurityBloc(
          getIt<GetAccountRelatedUseCase>(),
          getIt<DeleteAccountRelatedUseCase>(),
        ));

    getIt.registerFactory(() => ReferralsBloc(
          getIt<GetRebateInfoUseCase>(),
          getIt<GetRebateListUseCase>(),
          getIt<GetInviteeListUseCase>(),
          getIt<SetReferralCodeUseCase>(),
        ));

    getIt.registerFactory(() => ActivePositionBloc(
          getIt<PairService>(),
          getIt<AccountPositionService>(),
          getIt<ReverseOrderUseCase>(),
          getIt<SubmitMarketPriceCloseOrderUseCase>(),
          getIt<GetShowOrderConfirmUseCase>(),
          getIt<SaveShowOrderConfirmUseCase>(),
          getIt<TradingConfigService>(),
          getIt<SubmitUpdatePositionTpslUseCase>(),
          getIt<SubmitUpdatePositionCollateralUseCase>(),
          getIt<DecimalConfigService>(),
          getIt<AccountCrossEquityService>(),
        ));

    getIt.registerFactory(() => OpenOrderBloc(
          getIt<PairService>(),
          getIt<AccountTradeService>(),
          getIt<SubmitUpdateOpenOrderTpslUseCase>(),
          getIt<CancelOrderUseCase>(),
        ));

    getIt.registerFactory(() => OrderBookBloc(
          getIt<WebsocketManagerV1>(),
          getIt<WebsocketDispatchServiceV1>(),
          getIt<TransferApiService>(),
        ));

    getIt.registerFactory(
      () => TradeBloc(
        getIt<PairService>(),
        getIt<WebsocketDispatchService>(),
        getIt<AccountPositionService>(),
        getIt<UserAssetsService>(),
        getIt<AccountCrossEquityService>(),
        getIt<DecimalConfigService>(),
        getIt<CoinService>(),
        getIt<IsLoginUseCase>(),
        getIt<GetKLineDataUseCase>(),
        getIt<GetPairConfigUseCase>(),
        getIt<GetCollateralListUseCase>(),
        getIt<GetUserAssetsUseCase>(),
        getIt<SubscribeTickerCancelOtherTickerUseCase>(),
        getIt<SubmitOpenOrderUseCase>(),
        getIt<SubmitMarketPriceCloseOrderUseCase>(),
        getIt<SubmitLimitPriceCloseOrderUseCase>(),
        getIt<ChangePairFavStateUseCase>(),
        getIt<GetPairFavStateUseCase>(),
        getIt<GetKLineGranularityUseCase>(),
        getIt<GetKLineMainIndicatorUseCase>(),
        getIt<GetKLineSubIndicatorUseCase>(),
        getIt<GetKLineCandlestickStyleUseCase>(),
        getIt<SaveKLineGranularityUseCase>(),
        getIt<SaveKLineMainIndicatorUseCase>(),
        getIt<SaveKLineSubIndicatorUseCase>(),
        getIt<SaveKLineCandlestickStyleUseCase>(),
        getIt<GetUserSelectedCollateralCoinUseCase>(),
        getIt<SaveUserSelectedCollateralCoinUseCase>(),
        getIt<GetUserSelectedPairIdUseCase>(),
        getIt<SaveUserSelectedPairIdUseCase>(),
        getIt<GetUserSelectedLeverageUseCase>(),
        getIt<SaveUserSelectedLeverageUseCase>(),
        getIt<GetUserSelectedOrderTypeUseCase>(),
        getIt<SaveUserSelectedOrderTypeUseCase>(),
        getIt<GetUserSelectedOpenOrderTypeUseCase>(),
        getIt<SaveUserSelectedOpenOrderTypeUseCase>(),
        getIt<GetUserSelectedPositionModeUseCase>(),
        getIt<SaveUserSelectedPositionModeUseCase>(),
        getIt<GetUserSelectedPositionTypeUseCase>(),
        getIt<SaveUserSelectedPositionTypeUseCase>(),
        getIt<GetUserSelectedFeeModeUseCase>(),
        getIt<SaveUserSelectedFeeModeUseCase>(),
        getIt<GetUserSelectedCollateralAmountUseCase>(),
        getIt<SaveUserSelectedCollateralAmountUseCase>(),
        getIt<GetShowOrderConfirmUseCase>(),
        getIt<SaveShowOrderConfirmUseCase>(),
        getIt<TradeFillService>(),
        getIt<GetUseAutoSwitchToMaxLeverageUseCase>(),
        getIt<SaveUseAutoSwitchToMaxLeverageUseCase>(),
        getIt<GetMaxLeverageChangeAlertUseCase>(),
        getIt<SaveMaxLeverageChangeAlertUseCase>(),
      ),
    );

    getIt.registerFactory(
      () => InnovationBloc(
        getIt<GetUserSelectedPairIdUseCase>(),
        getIt<InnovationService>(),
        getIt<GetUserSelectedInnovationUseCase>(),
        getIt<SaveUserSelectedInnovationUseCase>(),
      ),
    );

    getIt.registerFactory<PairSelectorBottomSheetBloc>(() => PairSelectorBottomSheetBloc(
          getIt<PairService>(),
        ));

    getIt.registerFactory<TradeHistoryBloc>(() => TradeHistoryBloc(getIt<GetTradeHistoryUseCase>()));
    getIt.registerFactory<TransactionHistoryBloc>(() => TransactionHistoryBloc(getIt<GetTransactionHistoryUseCase>()));

    getIt.registerFactory<PositionDetailBloc>(
      () => PositionDetailBloc(
        getIt<WebsocketDispatchService>(),
        getIt<PairService>(),
        getIt<AccountPositionService>(),
        getIt<SubscribeTickerNoCancelOtherTickerUseCase>(),
        getIt<SubmitUpdatePositionTpslUseCase>(),
        getIt<SubmitUpdatePositionCollateralUseCase>(),
        getIt<ReverseOrderUseCase>(),
        getIt<SubmitMarketPriceCloseOrderUseCase>(),
        getIt<TradingConfigService>(),
        getIt<GetShowOrderConfirmUseCase>(),
        getIt<SaveShowOrderConfirmUseCase>(),
      ),
    );

    getIt.registerFactory<OpenOrderDetailBloc>(
      () => OpenOrderDetailBloc(
        getIt<WebsocketDispatchService>(),
        getIt<PairService>(),
        getIt<AccountTradeService>(),
        getIt<SubscribeTickerNoCancelOtherTickerUseCase>(),
        getIt<SubmitUpdateOpenOrderTpslUseCase>(),
        getIt<CancelOrderUseCase>(),
      ),
    );

    getIt.registerFactory<WebviewBloc>(
      () => WebviewBloc(),
    );

    getIt.registerFactory<CampaignBloc>(
      () => CampaignBloc(
        getIt<GetCampaignConfUseCase>(),
        getIt<GetCampaignUserUseCase>(),
      ),
    );

    getIt.registerFactory<CloseOrderConfirmBloc>(
      () => CloseOrderConfirmBloc(
        getIt<WebsocketDispatchService>(),
        getIt<PairService>(),
        getIt<AccountPositionService>(),
        getIt<SubmitMarketPriceCloseOrderUseCase>(),
        getIt<SubmitLimitPriceCloseOrderUseCase>(),
        getIt<SubscribeTickerNoCancelOtherTickerUseCase>(),
        getIt<TradingConfigService>(),
        getIt<SaveShowOrderConfirmUseCase>(),
      ),
    );

    getIt.registerFactory<QuickSurveyBloc>(
      () => QuickSurveyBloc(
        getIt<SubmitQuickSurveyUseCase>(),
      ),
    );

    getIt.registerSingleton<NetworkLatencyBloc>(NetworkLatencyBloc(
      getIt<GetNetworkLatencyReminderStatusUseCase>(),
      getIt<SaveNetworkLatencyReminderStatusUseCase>(),
    ));

    getIt.registerFactory<ReverseOrderConfirmBloc>(
      () => ReverseOrderConfirmBloc(
        getIt<WebsocketDispatchService>(),
        getIt<PairService>(),
        getIt<AccountPositionService>(),
        getIt<ReverseOrderUseCase>(),
        getIt<SubscribeTickerNoCancelOtherTickerUseCase>(),
        getIt<TradingConfigService>(),
        getIt<SaveShowOrderConfirmUseCase>(),
      ),
    );

    getIt.registerFactory<PositionHistoryBloc>(
      () => PositionHistoryBloc(getIt<GetPositionHistoryUseCase>()),
    );
  }
}
