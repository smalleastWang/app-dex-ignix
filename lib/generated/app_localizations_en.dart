// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'IGNIX';

  @override
  String get welcome_tips_1 => 'Trade Smarter, Win Bigger';

  @override
  String get welcome_tips_2 => 'Zero Fees • Zero Slippage';

  @override
  String get welcome_skip_for_now => 'Skip for now';

  @override
  String get welcome_login => 'Log in';

  @override
  String get main_tab_discover => 'Home';

  @override
  String get main_tab_trade => 'Trade';

  @override
  String get main_tab_market => 'Market';

  @override
  String get main_tab_assets => 'Assets';

  @override
  String get login_log_in => 'Log in';

  @override
  String get login_select_login_method => 'Select Login Method';

  @override
  String get login_tips =>
      'Choose a suitable login method and remember your login credentials to ensure account security.';

  @override
  String get login_email => 'Log in with Email';

  @override
  String get login_desktop => 'Link Desktop Wallet';

  @override
  String get login_coming_soon => 'Coming Soon';

  @override
  String get login_connect_wallet => 'Connect Wallet';

  @override
  String get login_with_email_log_in_with_email => 'Log in with Email';

  @override
  String get login_with_email_log_in_or_sign_up => 'Log in or Sign up';

  @override
  String get login_with_email_log_in => 'Log in';

  @override
  String get login_with_email_your_email => 'Your Email';

  @override
  String get login_with_email_hint_email => 'Your@email.com';

  @override
  String get login_with_email_error_invalid_email => 'Invalid email.';

  @override
  String get login_with_email_error_empty_email => 'Empty email';

  @override
  String get login_with_email_verification_code => 'Verification Code';

  @override
  String get login_with_email_hint_digits => '6 digits';

  @override
  String get login_with_email_error_empty_digits => 'Empty verification code.';

  @override
  String get login_with_email_error_invalid_digits =>
      'Invalid verification code.';

  @override
  String get login_with_email_tips_check_email_login_code =>
      'Check your email for login code.';

  @override
  String get login_with_email_send_code => 'Send code';

  @override
  String get login_with_email_resend => 'Resend';

  @override
  String get login_with_email_sending => 'Sending...';

  @override
  String login_with_email_verify_code_countdown(Object second) {
    return '$second s';
  }

  @override
  String get login_with_email_verify_logging => 'Logging...';

  @override
  String get login_with_email_verify_login_failure => 'Login failure';

  @override
  String get login_with_email_verify_login_success => 'Login success';

  @override
  String get login_with_email_loading_account => 'Loading account...';

  @override
  String get login_with_email_didnt_get_an_email => 'Didn’t get an email?';

  @override
  String get link_desktop_wallet_qr_link => 'Code scanned.';

  @override
  String get link_desktop_wallet_qr_pending =>
      'Code scanned,\npending confirm on website.';

  @override
  String get link_desktop_wallet_protected_by_privy => 'Protected by Privy';

  @override
  String get link_desktop_wallet_protected_by_privy_info =>
      'Privy is a decentralized MPC wallet, all assets are self-custodied';

  @override
  String get wc_login_issue_detected => 'Login Issue Detected';

  @override
  String get wc_try_vpn => 'Try a different login method or connect via VPN.';

  @override
  String get wc_other_methods => 'Other Methods';

  @override
  String get cancel => 'Cancel';

  @override
  String get retry => 'Retry';

  @override
  String get details => 'Details';

  @override
  String get deposit => 'Deposit';

  @override
  String get withdraw => 'Withdraw';

  @override
  String get activity => 'Activity';

  @override
  String get node => 'Node';

  @override
  String get node_buy_tips => 'Please buy  on PC.';

  @override
  String get total_balance => 'Total Balance (USD)';

  @override
  String get total_balance_hidden => '******';

  @override
  String total_balance_value(String totalBalance) {
    return '≈ $totalBalance';
  }

  @override
  String get no_data => 'No Data';

  @override
  String get loading => 'Loading...';

  @override
  String get coin_name => 'Coin Name';

  @override
  String get amount_usd_value => 'Amount / USD Value';

  @override
  String get search_history => 'Search History';

  @override
  String get not_now => 'Not now';

  @override
  String get i_accept => 'I accept';

  @override
  String get discover_not_login =>
      'Trade Smarter, Win Bigger\nZero Fees • Zero Slippage';

  @override
  String get discover_pairs => 'Pairs';

  @override
  String get discover_pairs_trending => 'All';

  @override
  String get discover_pairs_favorite => 'Favorite';

  @override
  String get discover_pairs_new_listing => 'New Listing';

  @override
  String get discover_pairs_meme => 'Meme';

  @override
  String get discover_pairs_innovation => 'High Volatility';

  @override
  String get discover_pairs_innovation_zone_risk_alert =>
      'High Volatility Zone Notice';

  @override
  String get discover_pairs_innovation_zone_risk_alert_info =>
      'Assets in the High Volatility Zone are subject to higher profit-sharing rates due to their inherent liquidity limitations. Please refer to the Profit-Sharing Calculator for exact details. In addition, under the fixed-rate model, these assets may also incur higher slippage costs.';

  @override
  String get discover_pairs_innovation_dont_show_again => 'Don’t Show Again';

  @override
  String get discover_pairs_innovation_confirm_to_procceed =>
      'Confirm to Proceed';

  @override
  String get discover_pairs_24h_volume => '24h Volume';

  @override
  String get discover_pairs_price => 'Price';

  @override
  String get discover_pairs_24h_change => '24h Change';

  @override
  String get discover_public_trade => 'Public Trade';

  @override
  String get discover_public_trades => 'Public Trades';

  @override
  String get discover_public_user => 'User';

  @override
  String get discover_public_pair => 'Pair';

  @override
  String get discover_public_leverage => 'Leverage';

  @override
  String get discover_public_size => 'Size (\$)';

  @override
  String get discover_public_collateral => 'Collateral';

  @override
  String get discover_public_entry_price => 'Entry Price';

  @override
  String get discover_public_exit_price => 'Exit Price';

  @override
  String get discover_public_pnl => 'PNL(\$)';

  @override
  String get discover_public_roe => 'ROI(%)';

  @override
  String get discover_search_pairs => 'Search Pairs';

  @override
  String get discover_search => 'Search';

  @override
  String get discover_search_popular => 'Popular Searches';

  @override
  String get discover_search_results => 'Search Results';

  @override
  String get discover_search_rank => 'Rank';

  @override
  String get discover_search_name => 'Name';

  @override
  String get discover_search_last_price => 'Last Price';

  @override
  String get discover_holding_coins => 'Holding Coins';

  @override
  String get discover_trade_now => 'Trade Now';

  @override
  String get discover_back => 'Back';

  @override
  String get profile_assets => 'Assets';

  @override
  String get profile_balance => 'Balance';

  @override
  String get profile_positions => 'Positions';

  @override
  String get profile_symbol => 'Symbol';

  @override
  String get profile_size => 'Size (\$) ';

  @override
  String get profile_collateral => 'Collateral';

  @override
  String get profile_pnl => 'PNL%';

  @override
  String get profile_roi => 'ROI%';

  @override
  String get profile_referrals => 'Referrals';

  @override
  String get profile_overview => 'Overview';

  @override
  String get profile_today_pnl => 'Today\'s PNL';

  @override
  String profile_pnl_usdt(double pnl, double usdt) {
    return '$pnl USDT $usdt';
  }

  @override
  String get profile_asset => 'Asset';

  @override
  String get profile_trade_records => 'Trade Records';

  @override
  String get profile_history => 'History';

  @override
  String get profile_amount => 'Amount';

  @override
  String get profile_history_internal_transfer => 'Internal Transfer';

  @override
  String get profile_history_coin => 'Coin Name';

  @override
  String get profile_history_confirming => 'Confirming';

  @override
  String get profile_history_receive => 'Receive';

  @override
  String get profile_history_send => 'Send';

  @override
  String get profile_history_user => 'User';

  @override
  String get profile_detail_action => 'Action';

  @override
  String get profile_withdraw_mode => 'Withdraw Mode';

  @override
  String get profile_withdraw_mode_on_chain_withdraw => 'On-Chain Withdraw';

  @override
  String get profile_withdraw_mode_withdraw_coins =>
      'Withdraw Coins from IGNIX to other Exchanges / Wallet. Withdrawal fees required.';

  @override
  String get profile_withdraw_mode_internal_withdrawal => 'Internal Withdrawal';

  @override
  String get profile_withdraw_mode_surf_internal_transfer =>
      'IGNIX internal transfer, send via IGNIX User ID. No withdrawal fees.';

  @override
  String profile_withdraw_send(String value) {
    return 'Send $value';
  }

  @override
  String get profile_withdraw_send_user_id => 'User ID';

  @override
  String get profile_withdraw_send_enter_surf_user_id => 'Enter IGNIX User ID';

  @override
  String get profile_withdraw_send_withdrawal_amount => 'Withdraw Amount';

  @override
  String get profile_withdraw_send_available => 'Available';

  @override
  String get profile_withdraw_send_receive_amount => 'Receive Amount';

  @override
  String get profile_withdraw_send_fee => 'Fee';

  @override
  String get profile_deposit_amount => 'Deposit Amount';

  @override
  String get profile_deposit_minimum_addable => 'Minimum Addable';

  @override
  String get profile_deposit_model => 'Deposit Mode';

  @override
  String get profile_deposit_direct_deposit => 'Direct Deposit';

  @override
  String get profile_deposit_direct_deposit_info =>
      'Copy the deposit address and transfer funds from other centralized exchanges or wallets.';

  @override
  String get profile_deposit_cross_chain_deposit => 'Cross-Chain Deposit';

  @override
  String get profile_deposit_cross_chain_deposit_info =>
      'Switch to the corresponding blockchain and deposit via wallet.';

  @override
  String profile_deposit_estimated_deposit_time(String coinName) {
    return 'Estimated deposit time for $coinName Chain is 1~2 minutes';
  }

  @override
  String profile_deposit_switch_to_deposit(String chainName) {
    return 'Switch to $chainName to Deposit';
  }

  @override
  String get profile_deposit_approve_usdt => 'Approve USDT';

  @override
  String get profile_deposit_insufficient_balance => 'Insufficient balance';

  @override
  String get profile_transfer_search_coins => 'Search Coins';

  @override
  String get profile_transfer_search => 'Search';

  @override
  String get profile_transfer_search_results => 'Search Results';

  @override
  String get profile_transfer_trending => 'Trending';

  @override
  String get profile_transfer_coin_list => 'Coin List';

  @override
  String get profile_transfer_name => 'Name';

  @override
  String profile_transfer_deposit_set(String value) {
    return 'Deposit $value';
  }

  @override
  String profile_transfer_withdraw_set(String value) {
    return 'Withdraw $value';
  }

  @override
  String get profile_transfer_network => 'Network';

  @override
  String get profile_transfer_network_choose => 'Please choose network first';

  @override
  String get profile_transfer_contract_information => 'Contract Information';

  @override
  String get profile_transfer_choose_network => 'Choose Network';

  @override
  String get profile_transfer_choose_network_deposit_info =>
      'Please note that only supported networks on IGNIX platform are shown, if you deposit via another network your assets may be lost.';

  @override
  String get profile_transfer_deposit_address => 'Deposit Address';

  @override
  String get profile_transfer_minimum_deposit => 'Minimum Deposit';

  @override
  String profile_transfer_set(String value, String coinName) {
    return '> $value $coinName';
  }

  @override
  String get profile_transfer_contract_address => 'Contract Address';

  @override
  String get profile_transfer_contract_information_content =>
      'Please confirm that the contract address of the token is the same as the contract address of the deposit token. Different contract addresses may result in asset loss. For details on the current token contract address, please copy the link below and open it in your browser to view.';

  @override
  String get profile_transfer_i_understand => 'I Understand';

  @override
  String get profile_transfer_address => 'Address';

  @override
  String get profile_transfer_long_press_to_paste => 'Long press to paste';

  @override
  String get profile_transfer_withdrawal_amount => 'Withdraw Amount';

  @override
  String get profile_transfer_available => 'Available';

  @override
  String get profile_transfer_minium_withdrawal => 'Minium Withdrawal';

  @override
  String get profile_transfer_fee => 'Fee';

  @override
  String get profile_transfer_withdrawal_tip =>
      'Please note that withdrawal processing may take longer between 12 AM - 9 AM UTC+8 (Singapore Time) ';

  @override
  String get profile_transfer_receive_amount => 'Receive Amount';

  @override
  String get profile_transfer_choose_network_withdraw_info =>
      'Ensure the network matches the withdrawal address and the deposit platform support it, or assets may be lost.';

  @override
  String get profile_transfer_scan_qr_code => 'Scan QR Code';

  @override
  String get profile_transfer_upload_qr_code => 'Upload QR Code';

  @override
  String get settings => 'Settings';

  @override
  String get settings_address => 'Address/Email:';

  @override
  String get settings_uid => 'UID:';

  @override
  String get referrals => 'Referrals';

  @override
  String get referrals_share_now => 'Share Now';

  @override
  String get referrals_look_rule => 'View commission rules';

  @override
  String get settings_preference => 'Preference';

  @override
  String get settings_security => 'Security';

  @override
  String get settings_notification_settings => 'Notification Settings';

  @override
  String get settings_support => 'Support';

  @override
  String get settings_about_us => 'About Us';

  @override
  String get settings_log_out => 'Log out';

  @override
  String get referrals_earn_commissions => 'Earn Commissions';

  @override
  String get settings_account_type => 'Account Type:';

  @override
  String get settings_account_wallet => 'Account Wallet:';

  @override
  String get settings_surf_address => 'IGNIX Address:';

  @override
  String get settings_wallet => 'Wallet';

  @override
  String get settings_email => 'Email';

  @override
  String get settings_edit_avatar => 'Edit Avatar';

  @override
  String get settings_edit_avatar_info =>
      'Click the \"Select from Mobile Photo Album\" button below to change your profile picture.';

  @override
  String get settings_edit_avatar_btn => 'Select from Mobile Photo Album';

  @override
  String get settings_cancel => 'Cancel';

  @override
  String get settings_edit_nickname => 'Edit Nickname';

  @override
  String get settings_nickname => 'Nickname';

  @override
  String get settings_current_nickname => 'Current nickname';

  @override
  String get settings_new_nickname => 'New nickname';

  @override
  String get settings_edit_nickname_info => 'Please enter your new nickname';

  @override
  String get settings_edit_nickname_confirm => 'Confirm';

  @override
  String get settings_edit_nickname_error =>
      'Nicknames support a combination of 1 to 8 Chinese or English characters, numbers, underscores, or periods; special characters (e.g., #, @, !, %, spaces) are not supported; case-insensitive.';

  @override
  String get referrals_your_referral_code => 'Your Referral Code:';

  @override
  String get referrals_your_referral_link => 'Your Referral Link:';

  @override
  String get referrals_your_referral_qr_code => 'Your Referral QR Code:';

  @override
  String get referrals_referral_qr_code => 'Referral QR Code';

  @override
  String get referrals_my_inviter => 'My Inviter:';

  @override
  String get referrals_bindable => 'Bindable';

  @override
  String get referrals_total_rebates => 'Total Rebates (\$)';

  @override
  String get referrals_my_rebates => 'My Rebates  (\$)';

  @override
  String get referrals_today_rebates => 'Today Rebates (\$)';

  @override
  String get referrals_direct_indirect => 'Direct Referral/Indirect Referral';

  @override
  String get referrals_profit_share_referral_rete =>
      'Profit Share Referral Rate';

  @override
  String get referrals_flat_fee_referral_rete => 'Flat Fee Referral Rate';

  @override
  String get referrals_referral_rete => 'Referral Rate';

  @override
  String get referrals_rebates_type => 'Rebates Type';

  @override
  String get referrals_trading_volume => 'Trading volume (\$)';

  @override
  String get referrals_fixed_fee => 'Fixed fee (\$)';

  @override
  String get referrals_profit_sharing => 'Profit Sharing (\$)';

  @override
  String get referrals_earn_points => 'Earn points';

  @override
  String get referrals_total_flat_fee => 'Fixed commission rebate (\$)';

  @override
  String get referrals_total_profit_share => 'Total Profit Share (\$)';

  @override
  String get referrals_total_winnings => 'Profit sharing and rebates (\$)';

  @override
  String get referrals_my_invite_data => 'My invitation data';

  @override
  String get referrals_my_points_data => 'My points data';

  @override
  String get referrals_total_revenue => 'Total revenue (\$)';

  @override
  String get referrals_total_points => 'Total points';

  @override
  String get referrals_points_balance => 'Points balance';

  @override
  String get referrals_today_points => 'New points added today';

  @override
  String get referrals_invitee_list => 'Invitees List';

  @override
  String get referrals_rebates_history => 'Rebates History';

  @override
  String get referrals_user_id => 'User ID';

  @override
  String get referrals_invitation_time => 'Invitation Time';

  @override
  String get referrals_time => 'Time';

  @override
  String get referrals_nickname => 'Nickname';

  @override
  String get referrals_rebates_rebates => 'Rebates';

  @override
  String get referrals_sheet_referral_code => 'Referral Code';

  @override
  String get referrals_sheet_bind => 'Bind';

  @override
  String get referrals_sheet_your_inviter_code => 'Your Inviter’s Code';

  @override
  String get referrals_sheet_info =>
      'Enter inviter’s 6-digit code (check on his rebate page). The binding is irreversible. Please verify before proceeding.';

  @override
  String get referrals_info_1 =>
      'You have joined the SURF Affiliate Program. To view details, please visit the';

  @override
  String get referrals_info_2 => 'Referrals Management Dashboard';

  @override
  String get settings_preferences => 'Preferences';

  @override
  String get settings_preferences_language => 'Language';

  @override
  String get settings_preferences_language_en => 'English';

  @override
  String get settings_preferences_language_zh => '简体中文';

  @override
  String get settings_preferences_language_tl => 'ภาษาไทย';

  @override
  String get settings_preferences_appearance => 'Appearance';

  @override
  String get settings_preferences_appearance_dark_mode => 'Dark Mode';

  @override
  String get settings_preferences_appearance_light_mode => 'Light Mode';

  @override
  String get settings_preferences_appearance_system_mode => 'System Mode';

  @override
  String get settings_preferences_appearance_system => 'System';

  @override
  String get settings_preferences_appearance_dark => 'Dark';

  @override
  String get settings_preferences_appearance_light => 'Light';

  @override
  String get settings_preferences_color_preference => 'Color Preference';

  @override
  String get settings_preferences_color_preference_green_up =>
      'Green Up/Red Down';

  @override
  String get settings_preferences_color_preference_green_down =>
      'Green Down/Red Up';

  @override
  String get settings_security_account_related => 'Account Related';

  @override
  String get settings_security_logged_in_devices => 'Logged-in Devices';

  @override
  String get settings_security_account_related_current_login_device =>
      'Current Login Device';

  @override
  String get settings_security_account_related_device_details =>
      'Device Details';

  @override
  String get settings_security_account_related_application => 'Application';

  @override
  String get settings_security_account_related_ip_address => 'IP Address';

  @override
  String get settings_security_account_related_location => 'Location';

  @override
  String get settings_security_account_related_login_time => 'Login time';

  @override
  String get settings_security_account_related_tip_info =>
      'Location is estimated based on IP address and may be inaccurate.';

  @override
  String get settings_notification_settings_info =>
      'Turn on message notifications to receive timely updates on position status and platform updates.';

  @override
  String get settings_notification_settings_position_status =>
      'Position Status';

  @override
  String get settings_notification_settings_position_status_info =>
      'Notifications for profit/loss status and liquidation';

  @override
  String get settings_notification_settings_new_listing => 'New Listing';

  @override
  String get settings_notification_settings_new_listing_info =>
      'Notifications for new listings on IGNIX';

  @override
  String get settings_support_telegram => 'Telegram';

  @override
  String get settings_support_x => 'X';

  @override
  String get settings_support_docs => 'Docs';

  @override
  String settings_support_open_error(String value) {
    return 'Unable to open the $value';
  }

  @override
  String get settings_about_us_terms_of_use => 'Terms of Use';

  @override
  String get settings_about_us_check_update => 'Check Update';

  @override
  String get settings_about_us_check_update_info =>
      'No new released was found.';

  @override
  String get settings_about_us_check_update_ok => 'OK';

  @override
  String get settings_network_line => 'Network Line';

  @override
  String settings_network_line_num(int number) {
    return 'Network Line $number';
  }

  @override
  String settings_line_num(int number) {
    return 'Line $number';
  }

  @override
  String get stats => 'Stats';

  @override
  String get stats_trade => 'Trade';

  @override
  String get stats_leaderboard => 'Leaderboard';

  @override
  String get stats_fee_savings => 'Fee Savings';

  @override
  String get stats_total_trading_volume => 'Total Trading Volume';

  @override
  String get stats_platform_total_fee_savings => 'Platform Total Fee Savings';

  @override
  String get stats_my_total_fee_savings => 'My Total Fee Savings';

  @override
  String get stats_total_traders => 'Total Traders';

  @override
  String get stats_platform_pairs_data => 'Platform Pairs Data';

  @override
  String get stats_my_pairs_data => 'My Pairs Data';

  @override
  String get stats_total_profit_share => 'Total Profit Share';

  @override
  String get stats_effective_fee_rate => 'Effective Fee Rate';

  @override
  String get stats_daily_trading_volume => 'Daily Trading Volume';

  @override
  String get stats_daily_traders => 'Daily Traders';

  @override
  String stats_highest(String value) {
    return 'Highest: $value';
  }

  @override
  String stats_lowest(String value) {
    return 'Lowest: $value';
  }

  @override
  String stats_data_updated_every_mins(String value) {
    return 'Data updated every $value mins';
  }

  @override
  String get stats_top_trades => 'Top Trades';

  @override
  String get stats_top_traders => 'Top Traders';

  @override
  String get stats_top_referrers => 'Top Referrers';

  @override
  String get stats_top_gainers => 'Top Gainers';

  @override
  String get stats_top_donors => 'Top Donors';

  @override
  String get stats_pnl => 'PNL';

  @override
  String get stats_1d => '1D';

  @override
  String get stats_7d => '7D';

  @override
  String get stats_1m => '1M';

  @override
  String get stats_all_time => 'All Time';

  @override
  String get stats_rank => 'Rank';

  @override
  String get stats_user => 'User';

  @override
  String get stats_pair => 'Pair';

  @override
  String get stats_leverage => 'Leverage';

  @override
  String get stats_size => 'Size (\$)';

  @override
  String get stats_roi => 'ROI';

  @override
  String get stats_referral_level => 'Referral Level';

  @override
  String get stats_invitees_count => 'Invitees';

  @override
  String get stats_rebate => 'Rebate';

  @override
  String get stats_contest => 'Contest';

  @override
  String get stats_competition_rules => 'Competition Rules';

  @override
  String get stats_max_open_interest => 'Max OI (\$)';

  @override
  String get stats_avg_entry_price => 'Avg. Entry Price';

  @override
  String get stats_avg_exit_price => 'Avg. Exit Price';

  @override
  String get stats_realized_pnl => 'Realized PNL';

  @override
  String get stats_realized_roi => 'Realized ROI%';

  @override
  String get stats_trading_competition_rules => 'Trading Competition Rules';

  @override
  String get stats_competition_rules_1 =>
      'Competition Period: Aug 14, 16:00 - Aug 21, 16:00 (UTC+8)';

  @override
  String get stats_competition_rules_2 => 'Eligibility for Ranking:';

  @override
  String get stats_competition_rules_22 => 'Rankings are based on ROI%';

  @override
  String get stats_competition_rules_23 =>
      'Position margin must be at least 10 USD ';

  @override
  String get stats_competition_rules_24 =>
      'Only positions using Isolated Margin mode qualify.';

  @override
  String get stats_competition_rules_25 =>
      'Only fully closed positions will be counted.';

  @override
  String get stats_competition_rules_26 =>
      'Positions with any margin removal during the holding period will be excluded.';

  @override
  String text_field_please_enter_your(String value) {
    return 'Please enter your $value.';
  }

  @override
  String text_field_empty(String value) {
    return 'Empty $value.';
  }

  @override
  String text_field_invalid(String value) {
    return 'Invalid $value.';
  }

  @override
  String get trade_pair_selector_hint_search_pairs => 'Search Pairs';

  @override
  String get trade_collateral_selector_hint_search_collateral_type =>
      'Search Collateral Type';

  @override
  String get record_record => 'Record';

  @override
  String get record_trade_history => 'Trade History';

  @override
  String get record_transaction_history => 'Transaction History';

  @override
  String get open_long => 'Open Long';

  @override
  String get close_short => 'Close Short';

  @override
  String get open_short => 'Open Short';

  @override
  String get close_long => 'Close Long';

  @override
  String get position_mode_one_way => 'One-Way';

  @override
  String get position_mode_hedge => 'Hedge';

  @override
  String get position_mode_atomic => 'Atomic';

  @override
  String get order_type_market_order => 'Market Order';

  @override
  String get order_type_limit_order => 'Limit Order';

  @override
  String get order_type_stop_limit_order => 'Stop Limit Order';

  @override
  String get order_type_stop_market_order => 'Stop Market Order';

  @override
  String get order_type_trailing_stop_order => 'Trailing Stop Order';

  @override
  String get order_type_market => 'Market';

  @override
  String get order_type_limit => 'Limit';

  @override
  String get order_type_stop_limit => 'Stop Limit';

  @override
  String get order_type_stop_market => 'Stop Market';

  @override
  String get order_type_trailing_stop => 'Trailing Stop';

  @override
  String get order_type_reverse => 'Reverse';

  @override
  String get position_type_isolated => 'Isolated';

  @override
  String get position_type_cross => 'Cross';

  @override
  String get fee_mode => 'Fee Mode:';

  @override
  String get fee_mode_pnl => 'Profit Share';

  @override
  String get fee_mode_flat => 'Flat Fee';

  @override
  String get transaction_type_flat_fee => 'Flat Fee(Open)';

  @override
  String get transaction_type_margin => 'Margin';

  @override
  String get transaction_type_funding_fee => 'Funding Fee';

  @override
  String get transaction_type_share_pnl => 'Profit Share';

  @override
  String get transaction_type_pnl => 'Realized PNL';

  @override
  String get transaction_type_add_margin => 'Add margin';

  @override
  String get transaction_type_sl_fee => 'Stop Loss Fee';

  @override
  String get transaction_type_remove_margin => 'Remove Margin';

  @override
  String get transaction_type_add_voucher => 'Add Voucher';

  @override
  String get transaction_type_slippage_fee => 'Slippage Fee(Open)';

  @override
  String get transaction_type_liquidation_fee => 'Liquidation Fee';

  @override
  String get link_desktop_wallet => 'Link Desktop Wallet';

  @override
  String get scan_qr_ode => 'Scan QR Code';

  @override
  String get scan_qr_ode_info =>
      'Click the scan icon in the top right corner on desktop to generate a QR code to scan.';

  @override
  String get login_successful => 'Login successful!';

  @override
  String get trade_order_market_order => 'Market';

  @override
  String get trade_order_limit_order => 'Limit';

  @override
  String get trade_open_order_type_position_size => 'Position Size';

  @override
  String get trade_open_order_type_collateral => 'Collateral Value';

  @override
  String get trade_amount => 'Amount';

  @override
  String get trade_price => 'Price';

  @override
  String get trade_pnl_selector => 'PNL';

  @override
  String get trade_order_submitted_successfully =>
      'Order submitted successfully!';

  @override
  String get trade_retry => 'Retry';

  @override
  String get trade_tp_sl => 'TP/SL';

  @override
  String get trade_basic_mode => 'Basic Mode';

  @override
  String get trade_market => 'Market';

  @override
  String get trade_usdt => 'USDT';

  @override
  String get trade_collateral => 'Collateral';

  @override
  String get trade_avl_collateral => 'Avl. Collateral:';

  @override
  String get trade_collateral_value => 'Collateral Value:';

  @override
  String get trade_long => 'Long';

  @override
  String get trade_short => 'Short';

  @override
  String get trade_active_positions => 'Active Positions';

  @override
  String get trade_open_orders => 'Open Orders';

  @override
  String get trade_order_book => 'Order book';

  @override
  String get trade_symbol => 'Symbol';

  @override
  String get trade_size_leverage => 'Size / Leverage';

  @override
  String get trade_pnl => 'PNL (\$)';

  @override
  String get trade_action => 'Action';

  @override
  String get trade_reverse => 'Reverse';

  @override
  String get trade_close => 'Close';

  @override
  String get trade_entry_price => 'Entry Price';

  @override
  String get trade_cancel => 'Cancel';

  @override
  String get trade_settings => 'Settings';

  @override
  String get welcome_welcome_to_surf => 'Welcome to IGNIX';

  @override
  String get welcome_email_login => 'Email Login';

  @override
  String get welcome_connect_wallet => 'Connect Wallet';

  @override
  String get login_with_email_email_send_failed =>
      'The email send failed, please try again';

  @override
  String get login_with_email_enter_your_email => 'Enter Your Email';

  @override
  String get login_with_email_confirm => 'Confirm';

  @override
  String get login_with_email_privy_info =>
      'Privy is a decentralized MPC wallet, all assets are self-custodied';

  @override
  String get login_with_verify_email_please_enter_verification_code_1 =>
      'Please enter the verification code';

  @override
  String get login_with_verify_email_please_enter_verification_code_2 =>
      'Please check ';

  @override
  String get login_with_verify_email_please_enter_verification_code_3 =>
      ' for an email from privy.io and enter your code below.';

  @override
  String get login_with_verify_email_resend_code => 'Resend Code ';

  @override
  String get trade_history_realized_pnl => 'Realized PNL';

  @override
  String get trade_history_state => 'State';

  @override
  String get trade_history_size => 'Size';

  @override
  String get trade_history_executed => 'Executed';

  @override
  String get trade_history_type => 'Type';

  @override
  String get trade_history_action => 'Action';

  @override
  String get trade_history_execution_price => 'Execution Price';

  @override
  String get trade_history_collateral => 'Collateral';

  @override
  String get trade_history_fee => 'Fee';

  @override
  String get trade_history_funding_fee => 'Funding Fee';

  @override
  String get transaction_history_type => 'Type';

  @override
  String get transaction_history_currency => 'Currency';

  @override
  String get transaction_history_amount => 'Amount';

  @override
  String get version_app_update_required => 'App Update Required!';

  @override
  String get version_not_now => 'Not Now';

  @override
  String get version_update_web => 'Update in Browser';

  @override
  String get version_update_app => 'Update in App';

  @override
  String get version_update_ios => 'Update App';

  @override
  String get version_upgrading => 'Upgrading';

  @override
  String get version_upgrading_please_wait => 'Upgrading, please wait';

  @override
  String get version_downloading => 'Downloading...';

  @override
  String get version_update_failed => 'Update Failed!';

  @override
  String get version_update_failed_info =>
      'File parsing failed. Please download again.';

  @override
  String get version_re_download => 'Re-download';

  @override
  String get pullUpToLoadMore => 'Pull up to load more';

  @override
  String get loadFailure => 'Load failure';

  @override
  String get releaseToLoadMore => 'Release to load more';

  @override
  String get updated => 'updated';

  @override
  String get trade_kline_interval_1s => '1s';

  @override
  String get trade_kline_interval_1m => '1m';

  @override
  String get trade_kline_interval_5m => '5m';

  @override
  String get trade_kline_interval_15m => '15m';

  @override
  String get trade_kline_interval_30m => '30m';

  @override
  String get trade_kline_interval_1h => '1H';

  @override
  String get trade_kline_interval_2h => '2H';

  @override
  String get trade_kline_interval_4h => '4H';

  @override
  String get trade_kline_interval_6h => '6H';

  @override
  String get trade_kline_interval_12h => '12H';

  @override
  String get trade_kline_interval_1d => '1D';

  @override
  String get trade_kline_interval_3d => '3D';

  @override
  String get trade_kline_interval_5d => '5D';

  @override
  String get trade_kline_interval_week => '1W';

  @override
  String get trade_kline_select_granularity => 'Select Granularity';

  @override
  String get trade_kline_select_granularity_more => 'More';

  @override
  String get trade_kline_time => 'Time';

  @override
  String get trade_kline_open => 'Open';

  @override
  String get trade_kline_high => 'High';

  @override
  String get trade_kline_low => 'Low';

  @override
  String get trade_kline_change_amount => 'Change';

  @override
  String get trade_kline_change_percent => 'Change(%)';

  @override
  String get trade_kline_close => 'Close';

  @override
  String get trade_position_detail_pnl_roe => 'PNL(ROE%)';

  @override
  String get trade_position_detail_size => 'Size';

  @override
  String get trade_position_detail_collateral => 'Collateral';

  @override
  String get trade_position_detail_tp_sl => 'TP/SL';

  @override
  String get trade_position_detail_entry_price => 'Entry Price';

  @override
  String get trade_position_detail_funding_fee => 'Funding Fee';

  @override
  String get trade_position_detail_index_price => 'Index Price';

  @override
  String get trade_position_detail_liq_price => 'Liq. Price';

  @override
  String get trade_position_detail_reverse => 'Reverse';

  @override
  String get trade_position_detail_market => 'Market';

  @override
  String get trade_position_detail_share => 'Share';

  @override
  String get trade_share_position_entry_price => 'Entry Price';

  @override
  String get trade_share_position_current_price => 'Current Price';

  @override
  String get trade_share_position_execution_price => 'Execution Price';

  @override
  String get trade_share_position_collateral_asset => 'Collateral Asset';

  @override
  String get trade_share_position_referral_code => 'Referral Code: ';

  @override
  String get trade_share_position_trade_with_0_fees_on_surf =>
      'Trade with 0 fees on IGNIX!';

  @override
  String get trade_share_position_download => 'Download';

  @override
  String get trade_share_position_download_image_permission_denied =>
      'Download image permission denied';

  @override
  String get trade_share_position_download_image_success =>
      'Download image successfully';

  @override
  String get trade_share_position_share_failed => 'Share failed';

  @override
  String get trade_share_position_share_image => 'Share Image';

  @override
  String get trade_share_position_long => 'LONG';

  @override
  String get trade_share_position_short => 'SHORT';

  @override
  String get trade_share_position_pnl_share => 'PNL Share';

  @override
  String get trade_update_open_order_tp_sl => 'Update TP/SL';

  @override
  String get trade_update_open_order_tp_sl_price => 'Price';

  @override
  String get trade_update_open_order_tp_sl_take_profit => 'Take profit';

  @override
  String get trade_update_open_order_tp_sl_pnl => 'PNL';

  @override
  String get trade_update_open_order_tp_sl_est_profit => 'Est. Profit';

  @override
  String get trade_update_open_order_tp_sl_trigger_price => 'Trigger Price';

  @override
  String get trade_update_open_order_tp_sl_stop_loss => 'Stop Loss';

  @override
  String get trade_update_open_order_tp_sl_est_loss => 'Est. Loss';

  @override
  String get trade_update_open_order_tp_sl_clear_all => 'Clear All';

  @override
  String get trade_update_open_order_tp_sl_remove_tp_sl_order =>
      'To remove TP/SL order, clear the price and click the \"Confirm\" button.';

  @override
  String get trade_update_open_order_tp_sl_index_price => 'Index Price';

  @override
  String
      get trade_update_open_order_tp_sl_take_profit_price_for_this_trade_should_be =>
          'Take Profit Price for this trade should be';

  @override
  String get trade_update_open_order_tp_sl_higher => 'higher';

  @override
  String get trade_update_open_order_tp_sl_lower => 'lower';

  @override
  String
      get trade_update_open_order_tp_sl_stop_loss_price_for_this_trade_should_be =>
          'Stop Loss Price for this trade should be';

  @override
  String get trade_update_open_order_tp_sl_confirm => 'Confirm';

  @override
  String get trade_adjust_leverage => 'Adjust Leverage';

  @override
  String get trade_adjust_leverage_hint_text_leverage => 'Leverage';

  @override
  String get trade_adjust_leverage_clear => 'Clear';

  @override
  String get trade_adjust_leverage_confirm => 'Confirm';

  @override
  String get trade_basic_mode_open => 'Open';

  @override
  String get trade_basic_mode_close => 'Close';

  @override
  String get trade_basic_mode_order_detail => 'Order Detail';

  @override
  String get trade_basic_mode_position_size => 'Position Size';

  @override
  String get trade_basic_mode_collateral_amount => 'Collateral Amount';

  @override
  String trade_basic_mode_fee(String coinName) {
    return 'Fee($coinName)';
  }

  @override
  String trade_basic_mode_flat_fee(String coinName) {
    return 'Flat Fee($coinName)';
  }

  @override
  String trade_basic_mode_slippage_fee(String coinName) {
    return 'Slippage($coinName)';
  }

  @override
  String get trade_basic_mode_cross_margin_review => 'Cross Margin Review';

  @override
  String get trade_basic_mode_cross_margin_equity => 'Cross Margin Equity';

  @override
  String get trade_basic_mode_cross_margin_upnl => 'Cross Margin UPnL';

  @override
  String get trade_basic_mode_cross_margin_leverage => 'Cross Margin Leverage';

  @override
  String get trade_basic_mode_margin_health => 'Margin Health';

  @override
  String get trade_basic_mode_available_collateral => 'Avl. Collateral:';

  @override
  String get trade_basic_mode_collateral_value => 'Collateral Value:';

  @override
  String get trade_basic_mode_tp_sl => 'TP/SL';

  @override
  String get trade_basic_mode_take_profit => 'Take Profit';

  @override
  String get trade_basic_mode_price => 'Price';

  @override
  String get trade_basic_mode_pnl => 'PNL';

  @override
  String get trade_basic_mode_long_price => 'Long(Price):';

  @override
  String get trade_basic_mode_short_price => 'Short(Price):';

  @override
  String get trade_basic_mode_stop_loss => 'Stop Loss';

  @override
  String get trade_basic_mode_long_pnl => 'Long(PNL):';

  @override
  String get trade_basic_mode_short_pnl => 'Short(PNL):';

  @override
  String get trade_basic_mode_open_long => 'Long';

  @override
  String get trade_basic_mode_open_short => 'Short';

  @override
  String get trade_basic_mode_max => 'MAX';

  @override
  String get trade_basic_mode_available => 'Available:';

  @override
  String get trade_basic_mode_close_long => 'Close Long';

  @override
  String get trade_basic_mode_close_short => 'Close Short';

  @override
  String get trade_adjust_collateral => 'Adjust Collateral';

  @override
  String get trade_adjust_collateral_add => 'Add';

  @override
  String get trade_adjust_collateral_remove => 'Remove';

  @override
  String get trade_adjust_collateral_amount => 'Amount';

  @override
  String get trade_adjust_collateral_addable => 'Addable';

  @override
  String get trade_adjust_collateral_removable => 'Removable';

  @override
  String get trade_adjust_collateral_collateral => 'Collateral';

  @override
  String get trade_adjust_collateral_leverage => 'Leverage';

  @override
  String get trade_adjust_collateral_cost => 'Cost';

  @override
  String get trade_adjust_collateral_receive => 'Receive';

  @override
  String get trade_update_position_tp_sl => 'Update TP/SL';

  @override
  String get trade_update_position_tp_sl_take_profit => 'Take profit';

  @override
  String get trade_update_position_tp_sl_price => 'Price';

  @override
  String get trade_update_position_tp_sl_pnl => 'PNL';

  @override
  String get trade_update_position_tp_sl_est_profit => 'Est. Profit';

  @override
  String get trade_update_position_tp_sl_trigger_price => 'Trigger Price';

  @override
  String get trade_update_position_tp_sl_stop_loss => 'Stop Loss';

  @override
  String get trade_update_position_tp_sl_est_loss => 'Est. Loss';

  @override
  String get trade_update_position_tp_sl_clear_all => 'Clear All';

  @override
  String get trade_update_position_tp_sl_clear_all_description =>
      'To remove TP/SL order, clear the price and click the \"Confirm\" button.';

  @override
  String get trade_update_position_tp_sl_index_price => 'Index Price';

  @override
  String get trade_update_position_tp_sl_liq_price => 'Liq. Price';

  @override
  String get trade_update_position_tp_sl_confirm => 'Confirm';

  @override
  String get trade_margin_mode => 'Margin Mode';

  @override
  String get trade_margin_mode_cross => 'Cross';

  @override
  String get trade_margin_mode_cross_description =>
      'All positions under the same margin asset share the margin balance. If the margin health value falls below 1, all the available balance of the margin asset and all positions under the same margin asset will be liquidated.';

  @override
  String get trade_margin_mode_isolated => 'Isolate';

  @override
  String get trade_margin_mode_isolated_description =>
      'The required margin is deducted directly from the margin balance when opening a position. Liquidation would be triggered when the latest price of a long position falls below the liquidation price or the latest price of a short position rises above the liquidation price.';

  @override
  String get trade_failure_collateral_need_enter => 'Collateral need enter';

  @override
  String get trade_failure_insufficient_balance => 'Insufficient balance';

  @override
  String get trade_failure_limit_order_need_enter_price =>
      'Limit need enter price';

  @override
  String get trade_failure_submit_open_order => 'Failed to submit open order';

  @override
  String get trade_success_submit_open_order =>
      'Open order submitted successfully';

  @override
  String get trade_failure_submit_close_order => 'Failed to submit close order';

  @override
  String get trade_failure_no_position_for_close => 'No position for close';

  @override
  String trade_failure_fee_mode_no_switch(String mode) {
    return 'Your account has open positions in $mode Mode. Close all positions before switching.';
  }

  @override
  String trade_failure_position_mode_no_switch(String mode) {
    return 'Your account has open positions in $mode Mode. Close all positions before switching.';
  }

  @override
  String get trade_open_order_details => 'Open Order Details';

  @override
  String get trade_success_update_tp_sl => 'TPSL updated successfully!';

  @override
  String get trade_success_submit_close_order =>
      'Order submitted successfully!';

  @override
  String get trade_open_order_details_type => 'Type';

  @override
  String get trade_open_order_details_direction => 'Direction';

  @override
  String get trade_open_order_details_open_long => 'Open Long';

  @override
  String get trade_open_order_details_open_short => 'Open Short';

  @override
  String get trade_open_order_details_size => 'Size';

  @override
  String get trade_open_order_details_collateral => 'Collateral';

  @override
  String get trade_open_order_details_ask_price => 'Ask Price';

  @override
  String get trade_open_order_details_tp_sl => 'TP/SL';

  @override
  String get trade_open_order_details_cancel => 'Cancel';

  @override
  String get trade_position_mode => 'Position Mode';

  @override
  String get trade_position_mode_one_way => 'One-Way';

  @override
  String get trade_position_mode_one_way_description =>
      'In One-way Mode, a symbol only supports holding a position in one direction.';

  @override
  String get trade_position_mode_hedge => 'Hedge';

  @override
  String get trade_position_mode_hedge_description =>
      'In Hedge Mode, a symbol supports simultaneously holding long position and short position.';

  @override
  String get trade_position_mode_atomic => 'Atomic';

  @override
  String get trade_position_mode_atomic_description =>
      'In Atomic Mode each opening order will form an independent position.';

  @override
  String get trade_price_info_24h_volume => '24h Volume:';

  @override
  String get trade_price_info_funding => 'Funding:';

  @override
  String get trade_price_info_countdown => 'Countdown:';

  @override
  String get error_oops_something_went_wrong => 'Oops! Something went wrong.';

  @override
  String get error_retry => 'Retry';

  @override
  String get trade_active_position_failure_submit_close_order =>
      'Failed to submit close order';

  @override
  String get trade_active_position_success_submit_close_order =>
      'Close order submitted successfully';

  @override
  String get trade_active_position_failure_submit_reverse_order =>
      'Failed to submit reverse order';

  @override
  String get trade_active_position_success_submit_reverse_order =>
      'Reverse order submitted successfully';

  @override
  String get trade_open_order_failure_cancel_order => 'Failed to cancel order';

  @override
  String get trade_open_order_success_cancel_order =>
      'Cancel order successfully';

  @override
  String get transaction_history_learn_more => 'Learn More >';

  @override
  String get adv_surf_trading_competition => 'IGNIX Trading Competition';

  @override
  String get adv_surf_trading_competition_info =>
      'Trading Competition in Progress! Join with over 10 USDT collateral.';

  @override
  String get adv_campaign => 'Campaign';

  @override
  String get adv_surf_rewards_campagin => 'IGNIX Rewards Campagin';

  @override
  String adv_surf_rewards_campagin_info(String value) {
    return 'IGNIX’s Rewards Campaign Are Live! Complete tasks to earn up $value USDT in trial funds.';
  }

  @override
  String get adv_my_tasks => 'My Tasks';

  @override
  String get adv_distributed => 'Distributed';

  @override
  String get adv_progress_deposit => 'Progress (Deposit):';

  @override
  String get adv_progress_volume => 'Progress (Volume):';

  @override
  String get adv_pending_completion => 'Pending Completion...';

  @override
  String adv_task(String value1, String value2) {
    return 'Total deposit ≥$value1 USDT → Get $value2 USDT in trial funds.';
  }

  @override
  String adv_task_2(String value1, String value2) {
    return 'Total deposit ≥$value1 USDT + a valid transaction → Get $value2 USDT in trial funds.';
  }

  @override
  String adv_task_3(String value1, String value2, String value3) {
    return 'Total deposit ≥$value1 USDT + \$$value2 valid trading volume → Get $value3 USDT in trial funds.';
  }

  @override
  String get adv_reward_terms => 'Reward Terms';

  @override
  String get adv_eligibility => 'Eligibility: ';

  @override
  String get adv_event_period => 'Event Period: ';

  @override
  String get adv_trial_funds_distribution => 'Trial Funds Distribution:';

  @override
  String get adv_valid_trading_volume_definition =>
      'Valid Trading Volume Definition:';

  @override
  String get adv_trial_funds_usage => 'Trial Funds Usage:';

  @override
  String get adv_eligibility_info => 'All IGNIX User.';

  @override
  String get adv_trial_funds_distribution_info =>
      'Rewards will be distributed on a per-task basis. Upon completing designated tasks, trial funds will be automatically credited to your account balance.';

  @override
  String get adv_valid_trading_volume_definition_info =>
      'Profit Share Fee Mode: Only trades with >0.1% asset volatility per transaction';

  @override
  String get adv_valid_trading_volume_definition_info_2 =>
      'Flat Fee Mode: All trades are considered valid';

  @override
  String get adv_trial_funds_usage_info_1 =>
      'Only be used as collateral in perp trading';

  @override
  String get adv_trial_funds_usage_info_2 => 'Upon position closure:';

  @override
  String get adv_trial_funds_usage_info_3 =>
      '✓ Used trial funds will be burned';

  @override
  String get adv_trial_funds_usage_info_4 =>
      '✓ Profits (if any) are withdrawable';

  @override
  String get network_latency_error => 'Network Line Switch Reminder';

  @override
  String network_latency_error_info(String latency) {
    return 'Your current network route is experiencing latency ($latency ms), which may affect your trading experience. Please switch to the optimal network route.';
  }

  @override
  String get network_latency_ok => 'Switch to Optimal Network Line';

  @override
  String get roi_calculator_dialog_title =>
      'A variable fee was charged as a fraction of profits upon closing the trade';

  @override
  String get roi_calculator_dialog_desc_1 => 'Check ';

  @override
  String get roi_calculator_dialog_desc_2 => 'ROI Calculator';

  @override
  String get roi_calculator_dialog_desc_3 => ' for more details';

  @override
  String get roi_calculator_dialog_close => 'Close';

  @override
  String trade_position_detail_no_found_position(String positionId) {
    return 'No found position($positionId)';
  }

  @override
  String get trade_position_detail_failure_submit_tpsl =>
      'Failed to submit TP/SL';

  @override
  String get trade_position_detail_success_submit_tpsl =>
      'TP/SL submitted successfully';

  @override
  String get trade_position_detail_failure_submit_add_collateral =>
      'Failed to add margin';

  @override
  String get trade_position_detail_success_submit_add_collateral =>
      'Margin added successfully';

  @override
  String get trade_position_detail_failure_submit_remove_collateral =>
      'Failed to remove margin';

  @override
  String get trade_position_detail_success_submit_remove_collateral =>
      'Margin removed successfully';

  @override
  String get trade_position_detail_failure_submit_reverse_position =>
      'Failed to reverse position';

  @override
  String get trade_position_detail_success_submit_reverse_position =>
      'Position reversed successfully';

  @override
  String get trade_position_detail_failure_submit_close_position =>
      'Failed to close position';

  @override
  String get trade_position_detail_success_submit_close_position =>
      'Position closed successfully';

  @override
  String get trade_position_detail_failure_submit_limit_close =>
      'Failed to submit limit close';

  @override
  String get trade_position_detail_success_submit_limit_close =>
      'Limit close submitted successfully';

  @override
  String get trade_limit_close_position => 'Limit Close Position';

  @override
  String get trade_adjust_leverage_max => 'Max';

  @override
  String get trade_position_detail => 'Position Detail';

  @override
  String get trade_position_detail_status => 'Status';

  @override
  String get trade_position_detail_closed => 'Closed';

  @override
  String get trade_position_detail_i_know => 'I Know';

  @override
  String get trade_open_order_confirm => 'Open Order Confirmation';

  @override
  String get trade_open_order_confirm_dont_show_again => 'Don\'t show again.';

  @override
  String get trade_close_order_confirm => 'Close Order Confirmation';

  @override
  String get trade_close_order_confirm_dont_show_again => 'Don\'t show again.';

  @override
  String get trade_confirm => 'Confirm';

  @override
  String get trade_close_order_confirm_failure_fetch_position =>
      'Failed to fetch position';

  @override
  String get trade_close_order_confirm_close_price => 'Close Price';

  @override
  String get trade_close_order_confirm_pnl => 'Est. PNL(USDT)';

  @override
  String get trade_close_order_confirm_failure_submit_close_order =>
      'Failed to submit close order';

  @override
  String get trade_close_order_confirm_success_submit_close_order =>
      'Close order submitted successfully';

  @override
  String get quick_survey_title => 'IGNIX Quick Survey & Get Rewarded';

  @override
  String get quick_survey_info =>
      'Complete IGNIX’s quick survey to earn 50 USDT in trial bonus as a reward.';

  @override
  String get quick_survey_join_now => 'Join Now';

  @override
  String get quick_survey => 'Quick Survey';

  @override
  String get quick_survey_questions => 'Questions';

  @override
  String get quick_survey_q1 => 'Q1. How did you hear about IGNIX?';

  @override
  String get quick_survey_og_nft => 'OG Club / NFT Community';

  @override
  String get quick_survey_x_kol => 'X / KOL Sharing';

  @override
  String get quick_survey_search_engine => 'Search Engine';

  @override
  String get quick_survey_others => 'Others';

  @override
  String get quick_survey_short_answer => 'Short Answer (optional)';

  @override
  String get quick_survey_q2 =>
      'Q2. Do you use the Web version or the App version of IGNIX more often?';

  @override
  String get quick_survey_web => 'Web';

  @override
  String get quick_survey_app => 'App';

  @override
  String get quick_survey_q3 =>
      'Q3. Do you have any suggestions for improvement?';

  @override
  String get quick_survey_detailed_answer =>
      'Up to 200 characters can be entered.';

  @override
  String get quick_survey_submit => 'Submit';

  @override
  String get quick_survey_congrats => 'CONGRATS';

  @override
  String get quick_survey_congrats_info =>
      'Congrats! You\'ve completed the quick survey. 50 USDT in trial bonus has been credited to your account balance.';

  @override
  String get trade_failure_position_mode_no_switch_with_cross_position_type =>
      'Atomic Mode only support Isolated Margin.';

  @override
  String get trade_failure_position_type_no_switch_with_atomic_position_mode =>
      'Atomic Mode only support Isolated Margin.';

  @override
  String get trade_active_position_pnl => 'PNL';

  @override
  String get trade_active_position_roi => 'ROI%';

  @override
  String get trade_active_position_size => 'Size';

  @override
  String get trade_active_position_collateral => 'Collateral';

  @override
  String get trade_active_position_position_mmr => 'Position MMR';

  @override
  String get trade_active_position_entry_price => 'Entry Price';

  @override
  String get trade_active_position_index_price => 'Index Price';

  @override
  String get trade_active_position_liq_price => 'Liq. Price';

  @override
  String get trade_active_position_adjust_collateral => 'Adjust Collateral';

  @override
  String get trade_active_position_tpsl => 'TP/SL';

  @override
  String get trade_active_position_limit_close => 'Limit Close';

  @override
  String get trade_active_position_market_close => 'Market Close';

  @override
  String get trade_active_position_reverse => 'Reverse';

  @override
  String get trade_active_position_market_close_hint => 'Custom';

  @override
  String get trade_open_order_type => 'Type';

  @override
  String get trade_open_order_direction => 'Direction';

  @override
  String get trade_open_order_size => 'Size';

  @override
  String get trade_open_order_collateral => 'Collateral';

  @override
  String get trade_open_order_ask_price => 'Ask Price';

  @override
  String get trade_open_order_tpsl => 'TP/SL';

  @override
  String get trade_open_order_cancel => 'Cancel';

  @override
  String get trade_open_order_adjust_price => 'Adjust Price';

  @override
  String get trade_open_order_failure_update_tp_sl => 'Failed to update TP/SL';

  @override
  String get trade_open_order_success_update_tp_sl =>
      'TP/SL updated successfully!';

  @override
  String get trade_pro => 'Pro';

  @override
  String get trade_matket_price => 'Market Price';

  @override
  String get trade_limit_price => 'Limit Price';

  @override
  String trade_collateral_amount(String amount) {
    return 'Amount: $amount';
  }

  @override
  String get trade_collateral_amount_max => 'MAX';

  @override
  String get trade_settings_fee_mode => 'Fee Mode';

  @override
  String get trade_settings_margin_mode => 'Margin Mode';

  @override
  String get trade_settings_position_mode => 'Position Mode';

  @override
  String get trade_settings_collateral_type => 'Collateral Type';

  @override
  String get trade_settings_collateral_avl => 'Avl. Collateral:';

  @override
  String get trade_settings_collateral_value => 'Collateral Value:';

  @override
  String get trade_settings_orders_confirm => 'Orders Confirmation';

  @override
  String get trade_update_open_order_adjust_price => 'Adjust Price';

  @override
  String get trade_open_order_failure_update_adjust_price =>
      'Failed to update adjust price';

  @override
  String get trade_open_order_success_update_adjust_price =>
      'Adjust price updated successfully!';

  @override
  String get trade_update_open_order_adjust_price_tips =>
      'Please enter the new price for the open order.';

  @override
  String get trade_open_order_type_position_size_simple => 'Size';

  @override
  String get trade_open_order_type_collateral_simple => 'Collateral';

  @override
  String get keyboard_toolbar_done => 'Done';

  @override
  String trade_success_update_trade_fill(
      String pnl, String currency, String saved) {
    return 'PNL closed $pnl $currency\nFee saved $saved USDT.';
  }

  @override
  String get trade_adjust_leverage_use_auto_switch_to_max_leverage =>
      'Auto-switch to Maximum Leverage';

  @override
  String get trade_adjust_leverage_use_auto_switch_to_max_leverage_tips =>
      'When enabled, the system will automatically switch to the new maximum leverage whenever the maximum allowed leverage for the trading pair changes.';

  @override
  String trade_no_use_auto_switch_to_new_max_leverage_when_max_leverage_change(
      String symbol, String oldMaxLeverage, String newMaxLeverage) {
    return '$symbol maximum leverage has changed from ${oldMaxLeverage}x to ${newMaxLeverage}x';
  }

  @override
  String trade_use_auto_switch_to_new_max_leverage_when_max_leverage_change(
      String symbol, String oldMaxLeverage, String newMaxLeverage) {
    return '$symbol maximum leverage has changed from ${oldMaxLeverage}x to ${newMaxLeverage}x，and the leverage has been automatically switched to ${newMaxLeverage}x for you';
  }

  @override
  String get trade_adjust_leverage_max_leverage_change_alert =>
      'Maximum Leverage Change Alert';

  @override
  String get trade_adjust_leverage_max_leverage_change_alert_tips =>
      'When enabled, the system will notify you if the maximum allowable leverage for a trading pair changes.';

  @override
  String get trade_update_position_tpsl_position_size_available => 'Available:';

  @override
  String get trade_update_position_tpsl_position_size_position_size_amount =>
      'Amount';

  @override
  String get trade_settings_dialog_tips_ok => 'OK';

  @override
  String get trade_settings_fee_mode_tips_profit_share_title_1 =>
      'Profit Share';

  @override
  String get trade_settings_fee_mode_tips_profit_share_title_2 => 'Recommended';

  @override
  String get trade_settings_fee_mode_tips_profit_share_desc =>
      'Upon closing the position, a fraction of your profits (if any) is retained.';

  @override
  String get trade_settings_fee_mode_tips_flat_fee_title => 'Flat Fee';

  @override
  String get trade_settings_fee_mode_tips_flat_fee_desc =>
      'Trading Fee is charged upfront on position opening at certain fee rate, covering both opening and closing fees.';

  @override
  String get trade_settings_margin_mode_cross_title => 'Cross';

  @override
  String get trade_settings_margin_mode_cross_desc =>
      'Trading Fee is charged upfront on position opening at certain fee rate, covering both opening and closing fees.';

  @override
  String get trade_settings_margin_mode_isolated_title => 'Isolated';

  @override
  String get trade_settings_margin_mode_isolated_desc =>
      'Each trading pair has its own Isolated Margin Account. In theevent of liquidation, risk is isolated to that trading pair.';

  @override
  String get trade_settings_position_mode_one_way_title => 'One-Way';

  @override
  String get trade_settings_position_mode_one_way_desc =>
      'In One-way Mode, a symbol only supports holding a position in one direction.';

  @override
  String get trade_settings_position_mode_hedge_title => 'Hedge';

  @override
  String get trade_settings_position_mode_hedge_desc =>
      'In Hedge Mode, a symbol supports simultaneously holding long position and short position.';

  @override
  String get trade_settings_position_mode_atomic_title => 'Atomic';

  @override
  String get trade_settings_position_mode_atomic_desc =>
      'In Atomic Mode each opening order will form an independent position.';

  @override
  String get trade_collateral_selector_coin_name => 'Coin Name';

  @override
  String get trade_collateral_selector_amount_usd_value => 'Amount / USD Value';

  @override
  String get trade_collateral_selector_vouchers_tip_title => 'USDT (Vouchers)';

  @override
  String get trade_collateral_selector_vouchers_tip_desc =>
      'Profits are settled in USDT and can be withdrawn. Losses reduce the voucher balance but do not fully remove it until used up. Voucher itself cannot be withdrawn.';

  @override
  String get trade_collateral_selector_trial_bonus_tip_title =>
      'USDT (Trial Bonus)';

  @override
  String get trade_collateral_selector_trial_bonus_tip_desc =>
      'Profits are settled in USDT and can be withdrawn. Upon position close, the used bonus is removed. Trial bonus itself cannot be withdrawn.';

  @override
  String get trade_collateral_selector_dialog_tips_ok => 'OK';

  @override
  String get settings_network_line_switch_reminder => 'Switch Reminder';

  @override
  String get network_latency_switch_reminder => 'Don’t Show Again';

  @override
  String get trade_failure_leverage_need_enter => 'Leverage need enter';

  @override
  String
      trade_failure_open_long_order_take_profit_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return 'The take-profit value for a long position should be higher than $value';
  }

  @override
  String
      trade_failure_open_short_order_take_profit_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return 'The take-profit value for a short position should be lower than $value';
  }

  @override
  String
      trade_failure_open_long_order_stop_loss_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return 'The stop-loss value for a long position should be lower than $value';
  }

  @override
  String
      trade_failure_open_short_order_stop_loss_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return 'The stop-loss value for a short position should be higher than $value';
  }

  @override
  String
      get trade_failure_open_long_order_take_profit_limit_with_pnl_mode_flat_fee_mode =>
          'The take-profit value for a long position should be higher than 0.';

  @override
  String
      get trade_failure_open_short_order_take_profit_limit_with_pnl_mode_flat_fee_mode =>
          'The take-profit value for a short position should be lower than 0.';

  @override
  String
      get trade_failure_open_long_order_stop_loss_limit_with_pnl_mode_flat_fee_mode =>
          'The stop-loss value for a long position should be lower than 0.';

  @override
  String
      get trade_failure_open_short_order_stop_loss_limit_with_pnl_mode_flat_fee_mode =>
          'The stop-loss value for a short position should be higher than 0.';

  @override
  String get trade_failure_open_long_order_take_profit_limit_with_price_mode_profit_share_mode =>
      'The take-profit price for a long position should be higher than the order price by 0.1%.';

  @override
  String get trade_failure_open_short_order_take_profit_limit_with_price_mode_profit_share_mode =>
      'The take-profit price for a short position should be lower than the order price by 0.1%.';

  @override
  String get trade_failure_open_long_order_stop_loss_limit_with_price_mode_profit_share_mode =>
      'The stop-loss price for a long position should be lower than the order price by 0.1%.';

  @override
  String get trade_failure_open_short_order_stop_loss_limit_with_price_mode_profit_share_mode =>
      'The stop-loss price for a short position should be higher than the order price by 0.1%.';

  @override
  String get trade_failure_open_long_order_take_profit_limit_with_price_mode_flat_fee_mode =>
      'The take-profit price for a long position should be higher than the order price.';

  @override
  String get trade_failure_open_short_order_take_profit_limit_with_price_mode_flat_fee_mode =>
      'The take-profit price for a short position should be lower than the order price.';

  @override
  String get trade_failure_open_long_order_stop_loss_limit_with_price_mode_flat_fee_mode =>
      'The stop-loss price for a long position should be lower than the order price.';

  @override
  String get trade_failure_open_short_order_stop_loss_limit_with_price_mode_flat_fee_mode =>
      'The stop-loss price for a short position should be higher than the order price.';

  @override
  String
      trade_failure_exists_long_order_take_profit_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return 'The take-profit value for a long position should be higher than $value';
  }

  @override
  String
      trade_failure_exists_short_order_take_profit_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return 'The take-profit value for a short position should be lower than $value';
  }

  @override
  String
      trade_failure_exists_long_order_stop_loss_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return 'The stop-loss value for a long position should be lower than $value';
  }

  @override
  String
      trade_failure_exists_short_order_stop_loss_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return 'The stop-loss value for a short position should be higher than $value';
  }

  @override
  String
      get trade_failure_exists_long_order_take_profit_limit_with_pnl_mode_flat_fee_mode =>
          'The take-profit value for a long position should be higher than 0.';

  @override
  String
      get trade_failure_exists_short_order_take_profit_limit_with_pnl_mode_flat_fee_mode =>
          'The take-profit value for a short position should be lower than 0.';

  @override
  String
      get trade_failure_exists_long_order_stop_loss_limit_with_pnl_mode_flat_fee_mode =>
          'The stop-loss value for a long position should be lower than 0.';

  @override
  String
      get trade_failure_exists_short_order_stop_loss_limit_with_pnl_mode_flat_fee_mode =>
          'The stop-loss value for a short position should be higher than 0.';

  @override
  String get trade_failure_exists_long_order_take_profit_limit_with_price_mode_profit_share_mode =>
      'The take-profit price for a long position should be higher than the current price by 0.1%.';

  @override
  String get trade_failure_exists_short_order_take_profit_limit_with_price_mode_profit_share_mode =>
      'The take-profit price for a short position should be lower than the current price by 0.1%.';

  @override
  String get trade_failure_exists_long_order_stop_loss_limit_with_price_mode_profit_share_mode =>
      'The stop-loss price for a long position should be lower than the current price.';

  @override
  String get trade_failure_exists_short_order_stop_loss_limit_with_price_mode_profit_share_mode =>
      'The stop-loss price for a short position should be higher than the current price.';

  @override
  String get trade_failure_exists_long_order_take_profit_limit_with_price_mode_flat_fee_mode =>
      'The take-profit price for a long position should be higher than the current price.';

  @override
  String get trade_failure_exists_short_order_take_profit_limit_with_price_mode_flat_fee_mode =>
      'The take-profit price for a short position should be lower than the current price.';

  @override
  String get trade_failure_exists_long_order_stop_loss_limit_with_price_mode_flat_fee_mode =>
      'The stop-loss price for a long position should be lower than the current price.';

  @override
  String get trade_failure_exists_short_order_stop_loss_limit_with_price_mode_flat_fee_mode =>
      'The stop-loss price for a short position should be higher than the current price.';

  @override
  String get trade_active_position_position_mmr_infomation_title =>
      'Maintenance Margin Ratio';

  @override
  String get trade_active_position_position_mmr_infomation_desc =>
      'The Maintenance Margin Ratio measures the risk level of a contract position. The lower the ratio, the higher the risk of the position. When the Maintenance Margin Ratio is ≤100%, forced reduction or liquidation will be triggered.';

  @override
  String get trade_active_position_position_mmr_infomation_ok => 'OK';

  @override
  String get trade_reverse_order_confirm => 'Reverse Order Confirmation';

  @override
  String get trade_reverse_order_confirm_failure_fetch_position =>
      'Failed to fetch position';

  @override
  String get trade_reverse_order_confirm_failure_submit_reverse_order =>
      'Failed to submit reverse order';

  @override
  String get trade_reverse_order_confirm_success_submit_reverse_order =>
      'Reverse order submitted successfully';

  @override
  String get trade_close_reverse_confirm_price => 'Price';

  @override
  String get trade_order_mode_liquidation => 'Liq';

  @override
  String get trade_transaction_history_pnl_liquidation =>
      'When a position is liquidated, the system will settle it. After deducting liquidation fees, the remaining margin will be transferred to the funding pool.';

  @override
  String get trade_transaction_history_pnl_liquidation_ok => 'OK';

  @override
  String get modify_order_stop_loss_price_dialog_title =>
      'Stop-loss Price Reminder';

  @override
  String modify_long_order_stop_loss_price_dialog_desc(
      String liquidationPrice) {
    return 'The stop-loss trigger price you set is lower than or equal to the estimated liquidation price ($liquidationPrice). This may cause liquidation before the stop-loss is triggered. We recommend adjusting your stop-loss trigger price.';
  }

  @override
  String modify_short_order_stop_loss_price_dialog_desc(
      String liquidationPrice) {
    return 'The stop-loss trigger price you set is higher than or equal to the estimated liquidation price ($liquidationPrice). This may cause liquidation before the stop-loss is triggered. We recommend adjusting your stop-loss trigger price.';
  }

  @override
  String get modify_order_stop_loss_price_dialog_modify_order => 'Modify Order';

  @override
  String get modify_order_stop_loss_price_dialog_process => 'Process';

  @override
  String get disable_profit_share_for_coin =>
      'This Pair does not support Profit Share.\nPlease switch to Flat Fee mode';

  @override
  String get trade_trade => 'Trade';

  @override
  String get trade_leverage_settings => 'Leverage Settings';

  @override
  String get trade_order_settings => 'Order Settings';

  @override
  String get record_position_history => 'Position History';

  @override
  String get trade_position_history_status => 'Status: ';

  @override
  String get trade_position_history_type_open => 'Open';

  @override
  String get trade_position_history_type_close => 'Close';

  @override
  String get trade_position_history_type_liquidation => 'Liquidated';

  @override
  String get position_history_realized_pnl => 'Realized PNL';

  @override
  String get position_history_avg_enter_price => 'Avg. Entry Price';

  @override
  String get position_history_max_open_interest => 'Max Open Interest';

  @override
  String get position_history_realized_roi => 'Realized ROI%';

  @override
  String get position_history_avg_close_price => 'Avg. Close Price';

  @override
  String get position_history_close_volume => 'Close Volume';

  @override
  String get position_history_open_time => 'Open Time:';

  @override
  String get position_history_close_time => 'Close Time:';

  @override
  String get trade_position_share_username => 'User Name';

  @override
  String get trade_position_share_collateral_type => 'Collateral Type';

  @override
  String get trade_position_share_roe => 'ROI%';

  @override
  String get trade_share_position_trade_with_0_fees_on_surf_1 => 'Trade with ';

  @override
  String get trade_share_position_trade_with_0_fees_on_surf_2 => '0 fees';

  @override
  String get trade_share_position_trade_with_0_fees_on_surf_3 => ' on IGNIX!';

  @override
  String get trade_position_history_realized_pnl_popup_title =>
      'Realized PNL Details';

  @override
  String get trade_select_collateral => 'Select Collateral';

  @override
  String get trade_adjust_leverage_tips =>
      'High leverage carries a high risk of liquidation. Please manage your trading risk carefully.';

  @override
  String get trade_empty_active_position => 'No Open Positions';

  @override
  String get trade_empty_open_order => 'No Open Orders';

  @override
  String get trade_kline_candlestick_style_settings =>
      'Candlestick Style Settings';

  @override
  String get trade_kline_candlestick_style_classic => 'Classic Color';

  @override
  String get trade_kline_candlestick_style_surf => 'IGNIX Theme Color';
}
