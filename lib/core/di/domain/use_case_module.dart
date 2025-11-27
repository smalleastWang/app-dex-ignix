import 'dart:async';

import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/data/user/sources/user_api_service.dart';
import 'package:ignix/domain/market/repositories/market_repository.dart';
import 'package:ignix/domain/market/usecase/get_k_line_data_use_case.dart';
import 'package:ignix/domain/pool/repositories/pool_repository.dart';
import 'package:ignix/domain/pool/usecase/click_search_pair_use_case.dart';
import 'package:ignix/domain/pool/usecase/discover_search_history_delete_use_case.dart';
import 'package:ignix/domain/pool/usecase/discover_search_history_get_use_case.dart';
import 'package:ignix/domain/pool/usecase/discover_search_history_save_use_case.dart';
import 'package:ignix/domain/pool/usecase/discover_search_popular_use_case.dart';
import 'package:ignix/domain/pool/usecase/discover_search_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_collateral_list_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_innovation_confirm_alert_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_pair_config_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_pair_list_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_pool_pair_favorite_list_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_pool_pair_innovation_list_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_pool_pair_list_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_pool_pair_menu_list_use_case.dart';
import 'package:ignix/domain/pool/usecase/get_pool_pair_new_listing_list_use_case.dart';
import 'package:ignix/domain/pool/usecase/profile_search_history_delete_use_case.dart';
import 'package:ignix/domain/pool/usecase/profile_search_history_get_use_case.dart';
import 'package:ignix/domain/pool/usecase/profile_search_history_save_use_case.dart';
import 'package:ignix/domain/pool/usecase/set_innovation_confirm_alert_use_case.dart';
import 'package:ignix/domain/public/repositories/public_repository.dart';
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
import 'package:ignix/domain/public/usecase/get_rank_trade_use_case.dart';
import 'package:ignix/domain/public/usecase/get_trade_list_use_case.dart';
import 'package:ignix/domain/public/usecase/get_trading_config_use_case.dart';
import 'package:ignix/domain/settings/repositories/settings_repository.dart';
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
import 'package:ignix/domain/settings/usecase/set_theme_use_case.dart';
import 'package:ignix/domain/shared/repositories/config_repository.dart';
import 'package:ignix/domain/shared/repositories/websocket_repository.dart';
import 'package:ignix/domain/shared/usecase/get_decimal_config_use_case.dart';
import 'package:ignix/domain/shared/usecase/network_latency_checker_use_case.dart';
import 'package:ignix/domain/transfer/repositories/transfer_repository.dart';
import 'package:ignix/domain/transfer/usecase/deposit_submit_use_case.dart';
import 'package:ignix/domain/transfer/usecase/get_account_position_list_use_case.dart';
import 'package:ignix/domain/transfer/usecase/get_coin_chain_list_use_case.dart';
import 'package:ignix/domain/transfer/usecase/get_public_coin_list_use_case.dart';
import 'package:ignix/domain/transfer/usecase/get_withdraw_param_use_case.dart';
import 'package:ignix/domain/transfer/usecase/withdraw_submit_internal_use_case.dart';
import 'package:ignix/domain/transfer/usecase/withdraw_submit_use_case.dart';
import 'package:ignix/domain/user/repositories/user_repository.dart';
import 'package:ignix/domain/user/usecase/apply_for_login_use_case.dart';
import 'package:ignix/domain/user/usecase/cancel_order_use_case.dart';
import 'package:ignix/domain/user/usecase/change_pair_fav_state_use_case.dart';
import 'package:ignix/domain/user/usecase/get_account_info_use_case.dart';
import 'package:ignix/domain/user/usecase/get_assets_record_by_actions_use_case.dart';
import 'package:ignix/domain/user/usecase/get_assets_record_use_case.dart';
import 'package:ignix/domain/user/usecase/get_campaign_conf_use_case.dart';
import 'package:ignix/domain/user/usecase/get_campaign_user_use_case.dart';
import 'package:ignix/domain/user/usecase/get_future_flag_use_case.dart';
import 'package:ignix/domain/user/usecase/get_has_accept_use_case.dart';
import 'package:ignix/domain/user/usecase/get_has_seen_welcome_use_case.dart';
import 'package:ignix/domain/user/usecase/get_invitee_list_use_case.dart';
import 'package:ignix/domain/user/usecase/get_k_line_candlestick_style_use_case.dart';
import 'package:ignix/domain/user/usecase/get_k_line_granularity_use_case.dart';
import 'package:ignix/domain/user/usecase/get_k_line_main_indicator_use_case.dart';
import 'package:ignix/domain/user/usecase/get_k_line_sub_indicator_use_case.dart';
import 'package:ignix/domain/user/usecase/get_max_leverage_change_alert_use_case.dart';
import 'package:ignix/domain/user/usecase/get_open_order_use_case.dart';
import 'package:ignix/domain/user/usecase/get_pair_fav_state_use_case.dart';
import 'package:ignix/domain/user/usecase/get_position_history_use_case.dart';
import 'package:ignix/domain/user/usecase/get_position_use_case.dart';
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
import 'package:ignix/domain/user/usecase/get_user_token_use_case.dart';
import 'package:ignix/domain/user/usecase/is_login_use_case.dart';
import 'package:ignix/domain/user/usecase/login_fixed_code_use_case.dart';
import 'package:ignix/domain/user/usecase/login_use_case.dart';
import 'package:ignix/domain/user/usecase/logout_use_case.dart';
import 'package:ignix/domain/user/usecase/nonce_for_login_use_case.dart';
import 'package:ignix/domain/user/usecase/reverse_order_use_case.dart';
import 'package:ignix/domain/user/usecase/save_has_accept_use_case.dart';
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
import 'package:ignix/domain/user/usecase/set_future_flag_end_use_case.dart';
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
import 'package:ignix/service/favorite_service.dart';
import 'package:ignix/service/user_assets_service.dart';
import 'package:privy_flutter/privy_flutter.dart';

class UseCaseModule {
  static Future<void> configureUseCaseModuleInjection() async {
    getIt.registerSingleton<GetFutureFlagUseCase>(GetFutureFlagUseCase(getIt<PublicRepository>()));
    getIt.registerSingleton<SetFutureFlagEndUseCase>(SetFutureFlagEndUseCase(getIt<PublicRepository>()));
    getIt.registerFactory<GetHasAcceptUseCase>(() => GetHasAcceptUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveHasAcceptUseCase>(() => SaveHasAcceptUseCase(getIt<UserRepository>()));
    getIt.registerFactory<GetUserTokenUseCase>(() => GetUserTokenUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveUserTokenUseCase>(() => SaveUserTokenUseCase(getIt<UserRepository>()));
    getIt.registerFactory<LogoutUseCase>(
      () => LogoutUseCase(
        getIt<UserRepository>(),
        getIt<WebSocketRepository>(),
        getIt<Privy>(),
        getIt<AccountPositionService>(),
        getIt<AccountTradeService>(),
        getIt<UserAssetsService>(),
        getIt<AccountCrossEquityService>(),
      ),
    );
    getIt.registerFactory<IsLoginUseCase>(() => IsLoginUseCase(getIt<UserRepository>()));
    getIt.registerFactory<NonceForLoginUseCase>(() => NonceForLoginUseCase(getIt<UserRepository>()));

    getIt.registerFactory<GetThemeUseCase>(() => GetThemeUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveNewThemeUseCase>(() => SaveNewThemeUseCase(getIt<UserRepository>()));

    getIt.registerFactory<GetHasSeenWelcomeUseCase>(() => GetHasSeenWelcomeUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveHasSeenWelcomeUseCase>(() => SaveHasSeenWelcomeUseCase(getIt<UserRepository>()));

    getIt.registerFactory<SendEmailVerificationCodeUseCase>(() => SendEmailVerificationCodeUseCase(getIt<Privy>()));
    getIt.registerFactory<VerifyEmailCodeUseCase>(() => VerifyEmailCodeUseCase(getIt<Privy>()));
    getIt.registerFactory<LoginUseCase>(
      () => LoginUseCase(
        getIt<UserRepository>(),
        getIt<WebSocketRepository>(),
      ),
    );
    getIt.registerFactory<LoginFixedCodeUseCase>(
      () => LoginFixedCodeUseCase(
        getIt<UserRepository>(),
        getIt<WebSocketRepository>(),
      ),
    );

    getIt.registerFactory<GetAppInfoUseCase>(() => GetAppInfoUseCase(getIt<PublicRepository>()));
    getIt.registerFactory<GetTradeListUseCase>(() => GetTradeListUseCase(getIt<PublicRepository>()));
    getIt.registerFactory<GetPairProfitUseCase>(() => GetPairProfitUseCase(getIt<PublicRepository>()));
    getIt.registerFactory<GetDailyStatusUseCase>(() => GetDailyStatusUseCase(getIt<PublicRepository>()));
    getIt.registerFactory<GetPlatformStatusUseCase>(() => GetPlatformStatusUseCase(getIt<PublicRepository>()));

    getIt.registerFactory<GetRankAccountUseCase>(() => GetRankAccountUseCase(getIt<PublicRepository>()));
    getIt.registerFactory<GetRankRebateUseCase>(() => GetRankRebateUseCase(getIt<PublicRepository>()));
    getIt.registerFactory<GetRankTradeUseCase>(() => GetRankTradeUseCase(getIt<PublicRepository>()));
    getIt.registerFactory<GetRankContestUseCase>(() => GetRankContestUseCase(getIt<PublicRepository>()));
    getIt.registerFactory<GetRankPositionUseCase>(() => GetRankPositionUseCase(getIt<PublicRepository>()));

    getIt.registerFactory<ClickSearchPairUseCase>(() => ClickSearchPairUseCase(getIt<PoolRepository>()));
    getIt.registerFactory<GetPoolPairListUseCase>(() => GetPoolPairListUseCase(getIt<PoolRepository>()));
    getIt
        .registerFactory<GetPoolPairFavoriteListUseCase>(() => GetPoolPairFavoriteListUseCase(getIt<PoolRepository>()));
    getIt.registerFactory<GetPoolPairNewListingListUseCase>(
        () => GetPoolPairNewListingListUseCase(getIt<PoolRepository>()));
    getIt.registerFactory<GetPoolPairMenuListUseCase>(() => GetPoolPairMenuListUseCase(getIt<PoolRepository>()));
    getIt.registerFactory<GetPoolPairInnovationListUseCase>(
        () => GetPoolPairInnovationListUseCase(getIt<PoolRepository>()));
    getIt.registerFactory<DiscoverSearchHistorySaveUseCase>(
        () => DiscoverSearchHistorySaveUseCase(getIt<PoolRepository>()));
    getIt.registerFactory<DiscoverSearchHistoryDeleteUseCase>(
        () => DiscoverSearchHistoryDeleteUseCase(getIt<PoolRepository>()));
    getIt.registerFactory<DiscoverSearchHistoryGetUseCase>(
        () => DiscoverSearchHistoryGetUseCase(getIt<PoolRepository>()));
    getIt.registerFactory<DiscoverSearchPopularUseCase>(() => DiscoverSearchPopularUseCase(getIt<PoolRepository>()));
    getIt.registerFactory<DiscoverSearchUseCase>(() => DiscoverSearchUseCase(getIt<PoolRepository>()));
    getIt.registerFactory<ProfileSearchHistorySaveUseCase>(
        () => ProfileSearchHistorySaveUseCase(getIt<PoolRepository>()));
    getIt.registerFactory<ProfileSearchHistoryDeleteUseCase>(
        () => ProfileSearchHistoryDeleteUseCase(getIt<PoolRepository>()));
    getIt
        .registerFactory<ProfileSearchHistoryGetUseCase>(() => ProfileSearchHistoryGetUseCase(getIt<PoolRepository>()));

    getIt.registerFactory<SetPositionStatusUseCase>(() => SetPositionStatusUseCase(getIt<SettingsRepository>()));
    getIt.registerFactory<GetPositionStatusUseCase>(() => GetPositionStatusUseCase(getIt<SettingsRepository>()));
    getIt.registerFactory<SetNewListingUseCase>(() => SetNewListingUseCase(getIt<SettingsRepository>()));
    getIt.registerFactory<GetNewListingUseCase>(() => GetNewListingUseCase(getIt<SettingsRepository>()));
    getIt.registerFactory<SetLanguageCodeUseCase>(() => SetLanguageCodeUseCase(getIt<SettingsRepository>()));
    getIt.registerFactory<GetLanguageCodeUseCase>(() => GetLanguageCodeUseCase(getIt<SettingsRepository>()));
    getIt.registerFactory<SetNetworkLineUseCase>(() => SetNetworkLineUseCase(getIt<SettingsRepository>()));
    getIt.registerFactory<GetNetworkLineUseCase>(() => GetNetworkLineUseCase(getIt<SettingsRepository>()));
    getIt.registerFactory<SetColorPreferenceUseCase>(() => SetColorPreferenceUseCase(getIt<SettingsRepository>()));
    getIt.registerFactory<GetColorPreferenceUseCase>(() => GetColorPreferenceUseCase(getIt<SettingsRepository>()));
    getIt.registerFactory<SetThemeUseCase>(() => SetThemeUseCase(getIt<SettingsRepository>()));
    getIt.registerFactory<GetAccountRelatedUseCase>(() => GetAccountRelatedUseCase(getIt<SettingsRepository>()));
    getIt.registerFactory<DeleteAccountRelatedUseCase>(() => DeleteAccountRelatedUseCase(getIt<SettingsRepository>()));

    getIt.registerFactory<GetAssetsRecordByActionsUseCase>(
        () => GetAssetsRecordByActionsUseCase(getIt<UserRepository>()));
    getIt.registerFactory<GetAssetsRecordUseCase>(() => GetAssetsRecordUseCase(getIt<UserRepository>()));
    getIt.registerFactory<GetAccountInfoUseCase>(() => GetAccountInfoUseCase(getIt<UserRepository>()));
    getIt.registerFactory<UpdateUserNameUseCase>(() => UpdateUserNameUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SetReferralCodeUseCase>(() => SetReferralCodeUseCase(getIt<UserRepository>()));

    // 反佣
    getIt.registerFactory<GetInviteeListUseCase>(() => GetInviteeListUseCase(getIt<UserApiService>()));
    getIt.registerFactory<GetRebateListUseCase>(() => GetRebateListUseCase(getIt<UserApiService>()));
    getIt.registerFactory<GetRebateInfoUseCase>(() => GetRebateInfoUseCase(getIt<UserRepository>()));

    // 交易
    getIt.registerFactory<DepositSubmitUseCase>(() => DepositSubmitUseCase(getIt<TransferRepository>()));
    getIt.registerFactory<GetCoinChainListUseCase>(() => GetCoinChainListUseCase(getIt<TransferRepository>()));
    getIt.registerFactory<GetPublicCoinListUseCase>(() => GetPublicCoinListUseCase(getIt<TransferRepository>()));
    getIt.registerFactory<GetWithdrawParamUseCase>(() => GetWithdrawParamUseCase(getIt<TransferRepository>()));
    getIt.registerFactory<WithdrawSubmitInternalUseCase>(
        () => WithdrawSubmitInternalUseCase(getIt<TransferRepository>()));
    getIt.registerFactory<WithdrawSubmitUseCase>(() => WithdrawSubmitUseCase(getIt<TransferRepository>()));

    getIt.registerSingleton<GetDecimalConfigUseCase>(GetDecimalConfigUseCase(getIt<ConfigRepository>()));
    getIt.registerFactory<GetPairListUseCase>(() => GetPairListUseCase(getIt<PoolRepository>()));
    getIt.registerFactory<GetPairConfigUseCase>(() => GetPairConfigUseCase(getIt<PoolRepository>()));
    getIt.registerFactory<GetCollateralListUseCase>(() => GetCollateralListUseCase(getIt<PoolRepository>()));
    getIt.registerFactory<GetUserAssetsUseCase>(() => GetUserAssetsUseCase(getIt<UserRepository>()));

    getIt.registerFactory<GetTradeHistoryUseCase>(() => GetTradeHistoryUseCase(getIt<UserRepository>()));
    getIt.registerFactory<GetTransactionHistoryUseCase>(() => GetTransactionHistoryUseCase(getIt<UserRepository>()));
    getIt.registerFactory<GetPositionUseCase>(() => GetPositionUseCase(getIt<UserRepository>()));
    getIt.registerFactory<GetOpenOrderUseCase>(() => GetOpenOrderUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SubmitOpenOrderUseCase>(() => SubmitOpenOrderUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SubmitMarketPriceCloseOrderUseCase>(
        () => SubmitMarketPriceCloseOrderUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SubmitLimitPriceCloseOrderUseCase>(
        () => SubmitLimitPriceCloseOrderUseCase(getIt<UserRepository>()));
    getIt.registerFactory<ReverseOrderUseCase>(() => ReverseOrderUseCase(getIt<UserRepository>()));
    getIt.registerFactory<CancelOrderUseCase>(() => CancelOrderUseCase(getIt<UserRepository>()));
    getIt.registerFactory<ApplyForLoginUseCase>(() => ApplyForLoginUseCase(getIt<UserRepository>()));
    getIt.registerFactory<GetQrstatusUseCase>(() => GetQrstatusUseCase(getIt<UserRepository>()));

    getIt.registerFactory<GetKLineDataUseCase>(() => GetKLineDataUseCase(getIt<MarketRepository>()));

    getIt.registerFactory<SubmitUpdatePositionTpslUseCase>(
        () => SubmitUpdatePositionTpslUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SubmitUpdatePositionCollateralUseCase>(
        () => SubmitUpdatePositionCollateralUseCase(getIt<UserRepository>()));

    getIt.registerFactory<SubmitUpdateOpenOrderTpslUseCase>(
        () => SubmitUpdateOpenOrderTpslUseCase(getIt<UserRepository>()));

    getIt.registerFactory<ChangePairFavStateUseCase>(
      () => ChangePairFavStateUseCase(
        getIt<PoolRepository>(),
        getIt<FavoriteService>(),
      ),
    );
    getIt.registerFactory<GetPairFavStateUseCase>(() => GetPairFavStateUseCase(getIt<PoolRepository>()));

    getIt.registerFactory<SaveKLineGranularityUseCase>(() => SaveKLineGranularityUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveKLineMainIndicatorUseCase>(() => SaveKLineMainIndicatorUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveKLineSubIndicatorUseCase>(() => SaveKLineSubIndicatorUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveKLineCandlestickStyleUseCase>(
        () => SaveKLineCandlestickStyleUseCase(getIt<UserRepository>()));

    getIt.registerFactory<GetKLineGranularityUseCase>(() => GetKLineGranularityUseCase(getIt<UserRepository>()));
    getIt.registerFactory<GetKLineMainIndicatorUseCase>(() => GetKLineMainIndicatorUseCase(getIt<UserRepository>()));
    getIt.registerFactory<GetKLineSubIndicatorUseCase>(() => GetKLineSubIndicatorUseCase(getIt<UserRepository>()));
    getIt.registerFactory<GetKLineCandlestickStyleUseCase>(
        () => GetKLineCandlestickStyleUseCase(getIt<UserRepository>()));

    getIt.registerFactory<GetUserSelectedCollateralCoinUseCase>(
        () => GetUserSelectedCollateralCoinUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveUserSelectedCollateralCoinUseCase>(
        () => SaveUserSelectedCollateralCoinUseCase(getIt<UserRepository>()));

    getIt.registerFactory<GetUserSelectedPairIdUseCase>(() => GetUserSelectedPairIdUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveUserSelectedPairIdUseCase>(() => SaveUserSelectedPairIdUseCase(getIt<UserRepository>()));

    getIt
        .registerFactory<GetUserSelectedLeverageUseCase>(() => GetUserSelectedLeverageUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveUserSelectedLeverageUseCase>(
        () => SaveUserSelectedLeverageUseCase(getIt<UserRepository>()));

    getIt.registerFactory<GetUserSelectedOrderTypeUseCase>(
        () => GetUserSelectedOrderTypeUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveUserSelectedOrderTypeUseCase>(
        () => SaveUserSelectedOrderTypeUseCase(getIt<UserRepository>()));

    getIt.registerFactory<GetUserSelectedOpenOrderTypeUseCase>(
        () => GetUserSelectedOpenOrderTypeUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveUserSelectedOpenOrderTypeUseCase>(
        () => SaveUserSelectedOpenOrderTypeUseCase(getIt<UserRepository>()));

    getIt.registerFactory<GetUserSelectedPositionModeUseCase>(
        () => GetUserSelectedPositionModeUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveUserSelectedPositionModeUseCase>(
        () => SaveUserSelectedPositionModeUseCase(getIt<UserRepository>()));

    getIt.registerFactory<GetUserSelectedPositionTypeUseCase>(
        () => GetUserSelectedPositionTypeUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveUserSelectedPositionTypeUseCase>(
        () => SaveUserSelectedPositionTypeUseCase(getIt<UserRepository>()));

    getIt.registerFactory<GetUserSelectedFeeModeUseCase>(() => GetUserSelectedFeeModeUseCase(getIt<UserRepository>()));
    getIt
        .registerFactory<SaveUserSelectedFeeModeUseCase>(() => SaveUserSelectedFeeModeUseCase(getIt<UserRepository>()));

    getIt.registerFactory<GetUserSelectedCollateralAmountUseCase>(
        () => GetUserSelectedCollateralAmountUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveUserSelectedCollateralAmountUseCase>(
        () => SaveUserSelectedCollateralAmountUseCase(getIt<UserRepository>()));

    getIt.registerFactory<GetCampaignConfUseCase>(() => GetCampaignConfUseCase(getIt<UserRepository>()));
    getIt.registerFactory<GetCampaignUserUseCase>(() => GetCampaignUserUseCase(getIt<UserRepository>()));

    getIt.registerFactory<NetworkLatencyCheckerUseCase>(() => NetworkLatencyCheckerUseCase(getIt<ConfigRepository>()));

    getIt.registerFactory<GetNetworkLatencyReminderStatusUseCase>(
        () => GetNetworkLatencyReminderStatusUseCase(getIt<SettingsRepository>()));
    getIt.registerFactory<SaveNetworkLatencyReminderStatusUseCase>(
        () => SaveNetworkLatencyReminderStatusUseCase(getIt<SettingsRepository>()));

    getIt.registerFactory<GetShowOrderConfirmUseCase>(() => GetShowOrderConfirmUseCase(getIt<UserRepository>()));
    getIt.registerFactory<SaveShowOrderConfirmUseCase>(
      () => SaveShowOrderConfirmUseCase(getIt<UserRepository>()),
    );

    getIt.registerFactory<SubmitQuickSurveyUseCase>(
      () => SubmitQuickSurveyUseCase(getIt<UserRepository>()),
    );

    getIt.registerFactory<GetTradingConfigUseCase>(() => GetTradingConfigUseCase(getIt<PublicRepository>()));

    getIt.registerFactory<GetUseAutoSwitchToMaxLeverageUseCase>(
      () => GetUseAutoSwitchToMaxLeverageUseCase(getIt<UserRepository>()),
    );
    getIt.registerFactory<SaveUseAutoSwitchToMaxLeverageUseCase>(
      () => SaveUseAutoSwitchToMaxLeverageUseCase(getIt<UserRepository>()),
    );

    getIt.registerFactory<GetMaxLeverageChangeAlertUseCase>(
      () => GetMaxLeverageChangeAlertUseCase(getIt<UserRepository>()),
    );
    getIt.registerFactory<SaveMaxLeverageChangeAlertUseCase>(
      () => SaveMaxLeverageChangeAlertUseCase(getIt<UserRepository>()),
    );
    getIt.registerFactory<GetUserSelectedInnovationUseCase>(
      () => GetUserSelectedInnovationUseCase(getIt<UserRepository>()),
    );
    getIt.registerFactory<SaveUserSelectedInnovationUseCase>(
      () => SaveUserSelectedInnovationUseCase(getIt<UserRepository>()),
    );

    getIt.registerFactory<GetInnovationConfirmAlertUseCase>(
      () => GetInnovationConfirmAlertUseCase(getIt<PoolRepository>()),
    );
    getIt.registerFactory<SetInnovationConfirmAlertUseCase>(
      () => SetInnovationConfirmAlertUseCase(getIt<PoolRepository>()),
    );
    getIt.registerFactory<GetAccountPositionListUseCase>(
      () => GetAccountPositionListUseCase(getIt<TransferRepository>()),
    );
    getIt.registerFactory<GetHomePairsUseCase>(
      () => GetHomePairsUseCase(getIt<PublicRepository>()),
    );
    getIt.registerFactory<GetNoticeUseCase>(
      () => GetNoticeUseCase(getIt<PublicRepository>()),
    );
    getIt.registerFactory<GetPositionHistoryUseCase>(
      () => GetPositionHistoryUseCase(getIt<UserRepository>()),
    );
  }
}
