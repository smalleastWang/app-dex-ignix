import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('zh')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'IGNIX'**
  String get appName;

  /// No description provided for @welcome_tips_1.
  ///
  /// In en, this message translates to:
  /// **'Trade Smarter, Win Bigger'**
  String get welcome_tips_1;

  /// No description provided for @welcome_tips_2.
  ///
  /// In en, this message translates to:
  /// **'Zero Fees • Zero Slippage'**
  String get welcome_tips_2;

  /// No description provided for @welcome_skip_for_now.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get welcome_skip_for_now;

  /// No description provided for @welcome_login.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get welcome_login;

  /// No description provided for @main_tab_discover.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get main_tab_discover;

  /// No description provided for @main_tab_trade.
  ///
  /// In en, this message translates to:
  /// **'Trade'**
  String get main_tab_trade;

  /// No description provided for @main_tab_market.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get main_tab_market;

  /// No description provided for @main_tab_assets.
  ///
  /// In en, this message translates to:
  /// **'Assets'**
  String get main_tab_assets;

  /// No description provided for @login_log_in.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get login_log_in;

  /// No description provided for @login_select_login_method.
  ///
  /// In en, this message translates to:
  /// **'Select Login Method'**
  String get login_select_login_method;

  /// No description provided for @login_tips.
  ///
  /// In en, this message translates to:
  /// **'Choose a suitable login method and remember your login credentials to ensure account security.'**
  String get login_tips;

  /// No description provided for @login_email.
  ///
  /// In en, this message translates to:
  /// **'Log in with Email'**
  String get login_email;

  /// No description provided for @login_desktop.
  ///
  /// In en, this message translates to:
  /// **'Link Desktop Wallet'**
  String get login_desktop;

  /// No description provided for @login_coming_soon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get login_coming_soon;

  /// No description provided for @login_connect_wallet.
  ///
  /// In en, this message translates to:
  /// **'Connect Wallet'**
  String get login_connect_wallet;

  /// No description provided for @login_with_email_log_in_with_email.
  ///
  /// In en, this message translates to:
  /// **'Log in with Email'**
  String get login_with_email_log_in_with_email;

  /// No description provided for @login_with_email_log_in_or_sign_up.
  ///
  /// In en, this message translates to:
  /// **'Log in or Sign up'**
  String get login_with_email_log_in_or_sign_up;

  /// No description provided for @login_with_email_log_in.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get login_with_email_log_in;

  /// No description provided for @login_with_email_your_email.
  ///
  /// In en, this message translates to:
  /// **'Your Email'**
  String get login_with_email_your_email;

  /// No description provided for @login_with_email_hint_email.
  ///
  /// In en, this message translates to:
  /// **'Your@email.com'**
  String get login_with_email_hint_email;

  /// No description provided for @login_with_email_error_invalid_email.
  ///
  /// In en, this message translates to:
  /// **'Invalid email.'**
  String get login_with_email_error_invalid_email;

  /// No description provided for @login_with_email_error_empty_email.
  ///
  /// In en, this message translates to:
  /// **'Empty email'**
  String get login_with_email_error_empty_email;

  /// No description provided for @login_with_email_verification_code.
  ///
  /// In en, this message translates to:
  /// **'Verification Code'**
  String get login_with_email_verification_code;

  /// No description provided for @login_with_email_hint_digits.
  ///
  /// In en, this message translates to:
  /// **'6 digits'**
  String get login_with_email_hint_digits;

  /// No description provided for @login_with_email_error_empty_digits.
  ///
  /// In en, this message translates to:
  /// **'Empty verification code.'**
  String get login_with_email_error_empty_digits;

  /// No description provided for @login_with_email_error_invalid_digits.
  ///
  /// In en, this message translates to:
  /// **'Invalid verification code.'**
  String get login_with_email_error_invalid_digits;

  /// No description provided for @login_with_email_tips_check_email_login_code.
  ///
  /// In en, this message translates to:
  /// **'Check your email for login code.'**
  String get login_with_email_tips_check_email_login_code;

  /// No description provided for @login_with_email_send_code.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get login_with_email_send_code;

  /// No description provided for @login_with_email_resend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get login_with_email_resend;

  /// No description provided for @login_with_email_sending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get login_with_email_sending;

  /// No description provided for @login_with_email_verify_code_countdown.
  ///
  /// In en, this message translates to:
  /// **'{second} s'**
  String login_with_email_verify_code_countdown(Object second);

  /// No description provided for @login_with_email_verify_logging.
  ///
  /// In en, this message translates to:
  /// **'Logging...'**
  String get login_with_email_verify_logging;

  /// No description provided for @login_with_email_verify_login_failure.
  ///
  /// In en, this message translates to:
  /// **'Login failure'**
  String get login_with_email_verify_login_failure;

  /// No description provided for @login_with_email_verify_login_success.
  ///
  /// In en, this message translates to:
  /// **'Login success'**
  String get login_with_email_verify_login_success;

  /// No description provided for @login_with_email_loading_account.
  ///
  /// In en, this message translates to:
  /// **'Loading account...'**
  String get login_with_email_loading_account;

  /// No description provided for @login_with_email_didnt_get_an_email.
  ///
  /// In en, this message translates to:
  /// **'Didn’t get an email?'**
  String get login_with_email_didnt_get_an_email;

  /// No description provided for @link_desktop_wallet_qr_link.
  ///
  /// In en, this message translates to:
  /// **'Code scanned.'**
  String get link_desktop_wallet_qr_link;

  /// No description provided for @link_desktop_wallet_qr_pending.
  ///
  /// In en, this message translates to:
  /// **'Code scanned,\npending confirm on website.'**
  String get link_desktop_wallet_qr_pending;

  /// No description provided for @link_desktop_wallet_protected_by_privy.
  ///
  /// In en, this message translates to:
  /// **'Protected by Privy'**
  String get link_desktop_wallet_protected_by_privy;

  /// No description provided for @link_desktop_wallet_protected_by_privy_info.
  ///
  /// In en, this message translates to:
  /// **'Privy is a decentralized MPC wallet, all assets are self-custodied'**
  String get link_desktop_wallet_protected_by_privy_info;

  /// No description provided for @wc_login_issue_detected.
  ///
  /// In en, this message translates to:
  /// **'Login Issue Detected'**
  String get wc_login_issue_detected;

  /// No description provided for @wc_try_vpn.
  ///
  /// In en, this message translates to:
  /// **'Try a different login method or connect via VPN.'**
  String get wc_try_vpn;

  /// No description provided for @wc_other_methods.
  ///
  /// In en, this message translates to:
  /// **'Other Methods'**
  String get wc_other_methods;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @deposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get deposit;

  /// No description provided for @withdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get withdraw;

  /// No description provided for @activity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// No description provided for @node.
  ///
  /// In en, this message translates to:
  /// **'Node'**
  String get node;

  /// No description provided for @node_buy_tips.
  ///
  /// In en, this message translates to:
  /// **'Please buy  on PC.'**
  String get node_buy_tips;

  /// No description provided for @total_balance.
  ///
  /// In en, this message translates to:
  /// **'Total Balance (USD)'**
  String get total_balance;

  /// No description provided for @total_balance_hidden.
  ///
  /// In en, this message translates to:
  /// **'******'**
  String get total_balance_hidden;

  /// No description provided for @total_balance_value.
  ///
  /// In en, this message translates to:
  /// **'≈ {totalBalance}'**
  String total_balance_value(String totalBalance);

  /// No description provided for @no_data.
  ///
  /// In en, this message translates to:
  /// **'No Data'**
  String get no_data;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @coin_name.
  ///
  /// In en, this message translates to:
  /// **'Coin Name'**
  String get coin_name;

  /// No description provided for @amount_usd_value.
  ///
  /// In en, this message translates to:
  /// **'Amount / USD Value'**
  String get amount_usd_value;

  /// No description provided for @search_history.
  ///
  /// In en, this message translates to:
  /// **'Search History'**
  String get search_history;

  /// No description provided for @not_now.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get not_now;

  /// No description provided for @i_accept.
  ///
  /// In en, this message translates to:
  /// **'I accept'**
  String get i_accept;

  /// No description provided for @discover_not_login.
  ///
  /// In en, this message translates to:
  /// **'Trade Smarter, Win Bigger\nZero Fees • Zero Slippage'**
  String get discover_not_login;

  /// No description provided for @discover_pairs.
  ///
  /// In en, this message translates to:
  /// **'Pairs'**
  String get discover_pairs;

  /// No description provided for @discover_pairs_trending.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get discover_pairs_trending;

  /// No description provided for @discover_pairs_favorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get discover_pairs_favorite;

  /// No description provided for @discover_pairs_new_listing.
  ///
  /// In en, this message translates to:
  /// **'New Listing'**
  String get discover_pairs_new_listing;

  /// No description provided for @discover_pairs_meme.
  ///
  /// In en, this message translates to:
  /// **'Meme'**
  String get discover_pairs_meme;

  /// No description provided for @discover_pairs_innovation.
  ///
  /// In en, this message translates to:
  /// **'High Volatility'**
  String get discover_pairs_innovation;

  /// No description provided for @discover_pairs_innovation_zone_risk_alert.
  ///
  /// In en, this message translates to:
  /// **'High Volatility Zone Notice'**
  String get discover_pairs_innovation_zone_risk_alert;

  /// No description provided for @discover_pairs_innovation_zone_risk_alert_info.
  ///
  /// In en, this message translates to:
  /// **'Assets in the High Volatility Zone are subject to higher profit-sharing rates due to their inherent liquidity limitations. Please refer to the Profit-Sharing Calculator for exact details. In addition, under the fixed-rate model, these assets may also incur higher slippage costs.'**
  String get discover_pairs_innovation_zone_risk_alert_info;

  /// No description provided for @discover_pairs_innovation_dont_show_again.
  ///
  /// In en, this message translates to:
  /// **'Don’t Show Again'**
  String get discover_pairs_innovation_dont_show_again;

  /// No description provided for @discover_pairs_innovation_confirm_to_procceed.
  ///
  /// In en, this message translates to:
  /// **'Confirm to Proceed'**
  String get discover_pairs_innovation_confirm_to_procceed;

  /// No description provided for @discover_pairs_24h_volume.
  ///
  /// In en, this message translates to:
  /// **'24h Volume'**
  String get discover_pairs_24h_volume;

  /// No description provided for @discover_pairs_price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get discover_pairs_price;

  /// No description provided for @discover_pairs_24h_change.
  ///
  /// In en, this message translates to:
  /// **'24h Change'**
  String get discover_pairs_24h_change;

  /// No description provided for @discover_public_trade.
  ///
  /// In en, this message translates to:
  /// **'Public Trade'**
  String get discover_public_trade;

  /// No description provided for @discover_public_trades.
  ///
  /// In en, this message translates to:
  /// **'Public Trades'**
  String get discover_public_trades;

  /// No description provided for @discover_public_user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get discover_public_user;

  /// No description provided for @discover_public_pair.
  ///
  /// In en, this message translates to:
  /// **'Pair'**
  String get discover_public_pair;

  /// No description provided for @discover_public_leverage.
  ///
  /// In en, this message translates to:
  /// **'Leverage'**
  String get discover_public_leverage;

  /// No description provided for @discover_public_size.
  ///
  /// In en, this message translates to:
  /// **'Size (\$)'**
  String get discover_public_size;

  /// No description provided for @discover_public_collateral.
  ///
  /// In en, this message translates to:
  /// **'Collateral'**
  String get discover_public_collateral;

  /// No description provided for @discover_public_entry_price.
  ///
  /// In en, this message translates to:
  /// **'Entry Price'**
  String get discover_public_entry_price;

  /// No description provided for @discover_public_exit_price.
  ///
  /// In en, this message translates to:
  /// **'Exit Price'**
  String get discover_public_exit_price;

  /// No description provided for @discover_public_pnl.
  ///
  /// In en, this message translates to:
  /// **'PNL(\$)'**
  String get discover_public_pnl;

  /// No description provided for @discover_public_roe.
  ///
  /// In en, this message translates to:
  /// **'ROI(%)'**
  String get discover_public_roe;

  /// No description provided for @discover_search_pairs.
  ///
  /// In en, this message translates to:
  /// **'Search Pairs'**
  String get discover_search_pairs;

  /// No description provided for @discover_search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get discover_search;

  /// No description provided for @discover_search_popular.
  ///
  /// In en, this message translates to:
  /// **'Popular Searches'**
  String get discover_search_popular;

  /// No description provided for @discover_search_results.
  ///
  /// In en, this message translates to:
  /// **'Search Results'**
  String get discover_search_results;

  /// No description provided for @discover_search_rank.
  ///
  /// In en, this message translates to:
  /// **'Rank'**
  String get discover_search_rank;

  /// No description provided for @discover_search_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get discover_search_name;

  /// No description provided for @discover_search_last_price.
  ///
  /// In en, this message translates to:
  /// **'Last Price'**
  String get discover_search_last_price;

  /// No description provided for @discover_holding_coins.
  ///
  /// In en, this message translates to:
  /// **'Holding Coins'**
  String get discover_holding_coins;

  /// No description provided for @discover_trade_now.
  ///
  /// In en, this message translates to:
  /// **'Trade Now'**
  String get discover_trade_now;

  /// No description provided for @discover_back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get discover_back;

  /// No description provided for @profile_assets.
  ///
  /// In en, this message translates to:
  /// **'Assets'**
  String get profile_assets;

  /// No description provided for @profile_balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get profile_balance;

  /// No description provided for @profile_positions.
  ///
  /// In en, this message translates to:
  /// **'Positions'**
  String get profile_positions;

  /// No description provided for @profile_symbol.
  ///
  /// In en, this message translates to:
  /// **'Symbol'**
  String get profile_symbol;

  /// No description provided for @profile_size.
  ///
  /// In en, this message translates to:
  /// **'Size (\$) '**
  String get profile_size;

  /// No description provided for @profile_collateral.
  ///
  /// In en, this message translates to:
  /// **'Collateral'**
  String get profile_collateral;

  /// No description provided for @profile_pnl.
  ///
  /// In en, this message translates to:
  /// **'PNL%'**
  String get profile_pnl;

  /// No description provided for @profile_roi.
  ///
  /// In en, this message translates to:
  /// **'ROI%'**
  String get profile_roi;

  /// No description provided for @profile_referrals.
  ///
  /// In en, this message translates to:
  /// **'Referrals'**
  String get profile_referrals;

  /// No description provided for @profile_overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get profile_overview;

  /// No description provided for @profile_today_pnl.
  ///
  /// In en, this message translates to:
  /// **'Today\'s PNL'**
  String get profile_today_pnl;

  /// No description provided for @profile_pnl_usdt.
  ///
  /// In en, this message translates to:
  /// **'{pnl} USDT {usdt}'**
  String profile_pnl_usdt(double pnl, double usdt);

  /// No description provided for @profile_asset.
  ///
  /// In en, this message translates to:
  /// **'Asset'**
  String get profile_asset;

  /// No description provided for @profile_trade_records.
  ///
  /// In en, this message translates to:
  /// **'Trade Records'**
  String get profile_trade_records;

  /// No description provided for @profile_history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get profile_history;

  /// No description provided for @profile_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get profile_amount;

  /// No description provided for @profile_history_internal_transfer.
  ///
  /// In en, this message translates to:
  /// **'Internal Transfer'**
  String get profile_history_internal_transfer;

  /// No description provided for @profile_history_coin.
  ///
  /// In en, this message translates to:
  /// **'Coin Name'**
  String get profile_history_coin;

  /// No description provided for @profile_history_confirming.
  ///
  /// In en, this message translates to:
  /// **'Confirming'**
  String get profile_history_confirming;

  /// No description provided for @profile_history_receive.
  ///
  /// In en, this message translates to:
  /// **'Receive'**
  String get profile_history_receive;

  /// No description provided for @profile_history_send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get profile_history_send;

  /// No description provided for @profile_history_user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get profile_history_user;

  /// No description provided for @profile_detail_action.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get profile_detail_action;

  /// No description provided for @profile_withdraw_mode.
  ///
  /// In en, this message translates to:
  /// **'Withdraw Mode'**
  String get profile_withdraw_mode;

  /// No description provided for @profile_withdraw_mode_on_chain_withdraw.
  ///
  /// In en, this message translates to:
  /// **'On-Chain Withdraw'**
  String get profile_withdraw_mode_on_chain_withdraw;

  /// No description provided for @profile_withdraw_mode_withdraw_coins.
  ///
  /// In en, this message translates to:
  /// **'Withdraw Coins from IGNIX to other Exchanges / Wallet. Withdrawal fees required.'**
  String get profile_withdraw_mode_withdraw_coins;

  /// No description provided for @profile_withdraw_mode_internal_withdrawal.
  ///
  /// In en, this message translates to:
  /// **'Internal Withdrawal'**
  String get profile_withdraw_mode_internal_withdrawal;

  /// No description provided for @profile_withdraw_mode_surf_internal_transfer.
  ///
  /// In en, this message translates to:
  /// **'IGNIX internal transfer, send via IGNIX User ID. No withdrawal fees.'**
  String get profile_withdraw_mode_surf_internal_transfer;

  /// No description provided for @profile_withdraw_send.
  ///
  /// In en, this message translates to:
  /// **'Send {value}'**
  String profile_withdraw_send(String value);

  /// No description provided for @profile_withdraw_send_user_id.
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get profile_withdraw_send_user_id;

  /// No description provided for @profile_withdraw_send_enter_surf_user_id.
  ///
  /// In en, this message translates to:
  /// **'Enter IGNIX User ID'**
  String get profile_withdraw_send_enter_surf_user_id;

  /// No description provided for @profile_withdraw_send_withdrawal_amount.
  ///
  /// In en, this message translates to:
  /// **'Withdraw Amount'**
  String get profile_withdraw_send_withdrawal_amount;

  /// No description provided for @profile_withdraw_send_available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get profile_withdraw_send_available;

  /// No description provided for @profile_withdraw_send_receive_amount.
  ///
  /// In en, this message translates to:
  /// **'Receive Amount'**
  String get profile_withdraw_send_receive_amount;

  /// No description provided for @profile_withdraw_send_fee.
  ///
  /// In en, this message translates to:
  /// **'Fee'**
  String get profile_withdraw_send_fee;

  /// No description provided for @profile_deposit_amount.
  ///
  /// In en, this message translates to:
  /// **'Deposit Amount'**
  String get profile_deposit_amount;

  /// No description provided for @profile_deposit_minimum_addable.
  ///
  /// In en, this message translates to:
  /// **'Minimum Addable'**
  String get profile_deposit_minimum_addable;

  /// No description provided for @profile_deposit_model.
  ///
  /// In en, this message translates to:
  /// **'Deposit Mode'**
  String get profile_deposit_model;

  /// No description provided for @profile_deposit_direct_deposit.
  ///
  /// In en, this message translates to:
  /// **'Direct Deposit'**
  String get profile_deposit_direct_deposit;

  /// No description provided for @profile_deposit_direct_deposit_info.
  ///
  /// In en, this message translates to:
  /// **'Copy the deposit address and transfer funds from other centralized exchanges or wallets.'**
  String get profile_deposit_direct_deposit_info;

  /// No description provided for @profile_deposit_cross_chain_deposit.
  ///
  /// In en, this message translates to:
  /// **'Cross-Chain Deposit'**
  String get profile_deposit_cross_chain_deposit;

  /// No description provided for @profile_deposit_cross_chain_deposit_info.
  ///
  /// In en, this message translates to:
  /// **'Switch to the corresponding blockchain and deposit via wallet.'**
  String get profile_deposit_cross_chain_deposit_info;

  /// No description provided for @profile_deposit_estimated_deposit_time.
  ///
  /// In en, this message translates to:
  /// **'Estimated deposit time for {coinName} Chain is 1~2 minutes'**
  String profile_deposit_estimated_deposit_time(String coinName);

  /// No description provided for @profile_deposit_switch_to_deposit.
  ///
  /// In en, this message translates to:
  /// **'Switch to {chainName} to Deposit'**
  String profile_deposit_switch_to_deposit(String chainName);

  /// No description provided for @profile_deposit_approve_usdt.
  ///
  /// In en, this message translates to:
  /// **'Approve USDT'**
  String get profile_deposit_approve_usdt;

  /// No description provided for @profile_deposit_insufficient_balance.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance'**
  String get profile_deposit_insufficient_balance;

  /// No description provided for @profile_transfer_search_coins.
  ///
  /// In en, this message translates to:
  /// **'Search Coins'**
  String get profile_transfer_search_coins;

  /// No description provided for @profile_transfer_search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get profile_transfer_search;

  /// No description provided for @profile_transfer_search_results.
  ///
  /// In en, this message translates to:
  /// **'Search Results'**
  String get profile_transfer_search_results;

  /// No description provided for @profile_transfer_trending.
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get profile_transfer_trending;

  /// No description provided for @profile_transfer_coin_list.
  ///
  /// In en, this message translates to:
  /// **'Coin List'**
  String get profile_transfer_coin_list;

  /// No description provided for @profile_transfer_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profile_transfer_name;

  /// No description provided for @profile_transfer_deposit_set.
  ///
  /// In en, this message translates to:
  /// **'Deposit {value}'**
  String profile_transfer_deposit_set(String value);

  /// No description provided for @profile_transfer_withdraw_set.
  ///
  /// In en, this message translates to:
  /// **'Withdraw {value}'**
  String profile_transfer_withdraw_set(String value);

  /// No description provided for @profile_transfer_network.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get profile_transfer_network;

  /// No description provided for @profile_transfer_network_choose.
  ///
  /// In en, this message translates to:
  /// **'Please choose network first'**
  String get profile_transfer_network_choose;

  /// No description provided for @profile_transfer_contract_information.
  ///
  /// In en, this message translates to:
  /// **'Contract Information'**
  String get profile_transfer_contract_information;

  /// No description provided for @profile_transfer_choose_network.
  ///
  /// In en, this message translates to:
  /// **'Choose Network'**
  String get profile_transfer_choose_network;

  /// No description provided for @profile_transfer_choose_network_deposit_info.
  ///
  /// In en, this message translates to:
  /// **'Please note that only supported networks on IGNIX platform are shown, if you deposit via another network your assets may be lost.'**
  String get profile_transfer_choose_network_deposit_info;

  /// No description provided for @profile_transfer_deposit_address.
  ///
  /// In en, this message translates to:
  /// **'Deposit Address'**
  String get profile_transfer_deposit_address;

  /// No description provided for @profile_transfer_minimum_deposit.
  ///
  /// In en, this message translates to:
  /// **'Minimum Deposit'**
  String get profile_transfer_minimum_deposit;

  /// No description provided for @profile_transfer_set.
  ///
  /// In en, this message translates to:
  /// **'> {value} {coinName}'**
  String profile_transfer_set(String value, String coinName);

  /// No description provided for @profile_transfer_contract_address.
  ///
  /// In en, this message translates to:
  /// **'Contract Address'**
  String get profile_transfer_contract_address;

  /// No description provided for @profile_transfer_contract_information_content.
  ///
  /// In en, this message translates to:
  /// **'Please confirm that the contract address of the token is the same as the contract address of the deposit token. Different contract addresses may result in asset loss. For details on the current token contract address, please copy the link below and open it in your browser to view.'**
  String get profile_transfer_contract_information_content;

  /// No description provided for @profile_transfer_i_understand.
  ///
  /// In en, this message translates to:
  /// **'I Understand'**
  String get profile_transfer_i_understand;

  /// No description provided for @profile_transfer_address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get profile_transfer_address;

  /// No description provided for @profile_transfer_long_press_to_paste.
  ///
  /// In en, this message translates to:
  /// **'Long press to paste'**
  String get profile_transfer_long_press_to_paste;

  /// No description provided for @profile_transfer_withdrawal_amount.
  ///
  /// In en, this message translates to:
  /// **'Withdraw Amount'**
  String get profile_transfer_withdrawal_amount;

  /// No description provided for @profile_transfer_available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get profile_transfer_available;

  /// No description provided for @profile_transfer_minium_withdrawal.
  ///
  /// In en, this message translates to:
  /// **'Minium Withdrawal'**
  String get profile_transfer_minium_withdrawal;

  /// No description provided for @profile_transfer_fee.
  ///
  /// In en, this message translates to:
  /// **'Fee'**
  String get profile_transfer_fee;

  /// No description provided for @profile_transfer_withdrawal_tip.
  ///
  /// In en, this message translates to:
  /// **'Please note that withdrawal processing may take longer between 12 AM - 9 AM UTC+8 (Singapore Time) '**
  String get profile_transfer_withdrawal_tip;

  /// No description provided for @profile_transfer_receive_amount.
  ///
  /// In en, this message translates to:
  /// **'Receive Amount'**
  String get profile_transfer_receive_amount;

  /// No description provided for @profile_transfer_choose_network_withdraw_info.
  ///
  /// In en, this message translates to:
  /// **'Ensure the network matches the withdrawal address and the deposit platform support it, or assets may be lost.'**
  String get profile_transfer_choose_network_withdraw_info;

  /// No description provided for @profile_transfer_scan_qr_code.
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get profile_transfer_scan_qr_code;

  /// No description provided for @profile_transfer_upload_qr_code.
  ///
  /// In en, this message translates to:
  /// **'Upload QR Code'**
  String get profile_transfer_upload_qr_code;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @settings_address.
  ///
  /// In en, this message translates to:
  /// **'Address/Email:'**
  String get settings_address;

  /// No description provided for @settings_uid.
  ///
  /// In en, this message translates to:
  /// **'UID:'**
  String get settings_uid;

  /// No description provided for @referrals.
  ///
  /// In en, this message translates to:
  /// **'Referrals'**
  String get referrals;

  /// No description provided for @referrals_share_now.
  ///
  /// In en, this message translates to:
  /// **'Share Now'**
  String get referrals_share_now;

  /// No description provided for @referrals_look_rule.
  ///
  /// In en, this message translates to:
  /// **'View commission rules'**
  String get referrals_look_rule;

  /// No description provided for @settings_preference.
  ///
  /// In en, this message translates to:
  /// **'Preference'**
  String get settings_preference;

  /// No description provided for @settings_security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get settings_security;

  /// No description provided for @settings_notification_settings.
  ///
  /// In en, this message translates to:
  /// **'Notification Settings'**
  String get settings_notification_settings;

  /// No description provided for @settings_support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get settings_support;

  /// No description provided for @settings_about_us.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get settings_about_us;

  /// No description provided for @settings_log_out.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get settings_log_out;

  /// No description provided for @referrals_earn_commissions.
  ///
  /// In en, this message translates to:
  /// **'Earn Commissions'**
  String get referrals_earn_commissions;

  /// No description provided for @settings_account_type.
  ///
  /// In en, this message translates to:
  /// **'Account Type:'**
  String get settings_account_type;

  /// No description provided for @settings_account_wallet.
  ///
  /// In en, this message translates to:
  /// **'Account Wallet:'**
  String get settings_account_wallet;

  /// No description provided for @settings_surf_address.
  ///
  /// In en, this message translates to:
  /// **'IGNIX Address:'**
  String get settings_surf_address;

  /// No description provided for @settings_wallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get settings_wallet;

  /// No description provided for @settings_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get settings_email;

  /// No description provided for @settings_edit_avatar.
  ///
  /// In en, this message translates to:
  /// **'Edit Avatar'**
  String get settings_edit_avatar;

  /// No description provided for @settings_edit_avatar_info.
  ///
  /// In en, this message translates to:
  /// **'Click the \"Select from Mobile Photo Album\" button below to change your profile picture.'**
  String get settings_edit_avatar_info;

  /// No description provided for @settings_edit_avatar_btn.
  ///
  /// In en, this message translates to:
  /// **'Select from Mobile Photo Album'**
  String get settings_edit_avatar_btn;

  /// No description provided for @settings_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get settings_cancel;

  /// No description provided for @settings_edit_nickname.
  ///
  /// In en, this message translates to:
  /// **'Edit Nickname'**
  String get settings_edit_nickname;

  /// No description provided for @settings_nickname.
  ///
  /// In en, this message translates to:
  /// **'Nickname'**
  String get settings_nickname;

  /// No description provided for @settings_current_nickname.
  ///
  /// In en, this message translates to:
  /// **'Current nickname'**
  String get settings_current_nickname;

  /// No description provided for @settings_new_nickname.
  ///
  /// In en, this message translates to:
  /// **'New nickname'**
  String get settings_new_nickname;

  /// No description provided for @settings_edit_nickname_info.
  ///
  /// In en, this message translates to:
  /// **'Please enter your new nickname'**
  String get settings_edit_nickname_info;

  /// No description provided for @settings_edit_nickname_confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get settings_edit_nickname_confirm;

  /// No description provided for @settings_edit_nickname_error.
  ///
  /// In en, this message translates to:
  /// **'Nicknames support a combination of 1 to 8 Chinese or English characters, numbers, underscores, or periods; special characters (e.g., #, @, !, %, spaces) are not supported; case-insensitive.'**
  String get settings_edit_nickname_error;

  /// No description provided for @referrals_your_referral_code.
  ///
  /// In en, this message translates to:
  /// **'Your Referral Code:'**
  String get referrals_your_referral_code;

  /// No description provided for @referrals_your_referral_link.
  ///
  /// In en, this message translates to:
  /// **'Your Referral Link:'**
  String get referrals_your_referral_link;

  /// No description provided for @referrals_your_referral_qr_code.
  ///
  /// In en, this message translates to:
  /// **'Your Referral QR Code:'**
  String get referrals_your_referral_qr_code;

  /// No description provided for @referrals_referral_qr_code.
  ///
  /// In en, this message translates to:
  /// **'Referral QR Code'**
  String get referrals_referral_qr_code;

  /// No description provided for @referrals_my_inviter.
  ///
  /// In en, this message translates to:
  /// **'My Inviter:'**
  String get referrals_my_inviter;

  /// No description provided for @referrals_bindable.
  ///
  /// In en, this message translates to:
  /// **'Bindable'**
  String get referrals_bindable;

  /// No description provided for @referrals_total_rebates.
  ///
  /// In en, this message translates to:
  /// **'Total Rebates (\$)'**
  String get referrals_total_rebates;

  /// No description provided for @referrals_my_rebates.
  ///
  /// In en, this message translates to:
  /// **'My Rebates  (\$)'**
  String get referrals_my_rebates;

  /// No description provided for @referrals_today_rebates.
  ///
  /// In en, this message translates to:
  /// **'Today Rebates (\$)'**
  String get referrals_today_rebates;

  /// No description provided for @referrals_direct_indirect.
  ///
  /// In en, this message translates to:
  /// **'Direct Referral/Indirect Referral'**
  String get referrals_direct_indirect;

  /// No description provided for @referrals_profit_share_referral_rete.
  ///
  /// In en, this message translates to:
  /// **'Profit Share Referral Rate'**
  String get referrals_profit_share_referral_rete;

  /// No description provided for @referrals_flat_fee_referral_rete.
  ///
  /// In en, this message translates to:
  /// **'Flat Fee Referral Rate'**
  String get referrals_flat_fee_referral_rete;

  /// No description provided for @referrals_referral_rete.
  ///
  /// In en, this message translates to:
  /// **'Referral Rate'**
  String get referrals_referral_rete;

  /// No description provided for @referrals_rebates_type.
  ///
  /// In en, this message translates to:
  /// **'Rebates Type'**
  String get referrals_rebates_type;

  /// No description provided for @referrals_trading_volume.
  ///
  /// In en, this message translates to:
  /// **'Trading volume (\$)'**
  String get referrals_trading_volume;

  /// No description provided for @referrals_fixed_fee.
  ///
  /// In en, this message translates to:
  /// **'Fixed fee (\$)'**
  String get referrals_fixed_fee;

  /// No description provided for @referrals_profit_sharing.
  ///
  /// In en, this message translates to:
  /// **'Profit Sharing (\$)'**
  String get referrals_profit_sharing;

  /// No description provided for @referrals_earn_points.
  ///
  /// In en, this message translates to:
  /// **'Earn points'**
  String get referrals_earn_points;

  /// No description provided for @referrals_total_flat_fee.
  ///
  /// In en, this message translates to:
  /// **'Fixed commission rebate (\$)'**
  String get referrals_total_flat_fee;

  /// No description provided for @referrals_total_profit_share.
  ///
  /// In en, this message translates to:
  /// **'Total Profit Share (\$)'**
  String get referrals_total_profit_share;

  /// No description provided for @referrals_total_winnings.
  ///
  /// In en, this message translates to:
  /// **'Profit sharing and rebates (\$)'**
  String get referrals_total_winnings;

  /// No description provided for @referrals_my_invite_data.
  ///
  /// In en, this message translates to:
  /// **'My invitation data'**
  String get referrals_my_invite_data;

  /// No description provided for @referrals_my_points_data.
  ///
  /// In en, this message translates to:
  /// **'My points data'**
  String get referrals_my_points_data;

  /// No description provided for @referrals_total_revenue.
  ///
  /// In en, this message translates to:
  /// **'Total revenue (\$)'**
  String get referrals_total_revenue;

  /// No description provided for @referrals_total_points.
  ///
  /// In en, this message translates to:
  /// **'Total points'**
  String get referrals_total_points;

  /// No description provided for @referrals_points_balance.
  ///
  /// In en, this message translates to:
  /// **'Points balance'**
  String get referrals_points_balance;

  /// No description provided for @referrals_today_points.
  ///
  /// In en, this message translates to:
  /// **'New points added today'**
  String get referrals_today_points;

  /// No description provided for @referrals_invitee_list.
  ///
  /// In en, this message translates to:
  /// **'Invitees List'**
  String get referrals_invitee_list;

  /// No description provided for @referrals_rebates_history.
  ///
  /// In en, this message translates to:
  /// **'Rebates History'**
  String get referrals_rebates_history;

  /// No description provided for @referrals_user_id.
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get referrals_user_id;

  /// No description provided for @referrals_invitation_time.
  ///
  /// In en, this message translates to:
  /// **'Invitation Time'**
  String get referrals_invitation_time;

  /// No description provided for @referrals_time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get referrals_time;

  /// No description provided for @referrals_nickname.
  ///
  /// In en, this message translates to:
  /// **'Nickname'**
  String get referrals_nickname;

  /// No description provided for @referrals_rebates_rebates.
  ///
  /// In en, this message translates to:
  /// **'Rebates'**
  String get referrals_rebates_rebates;

  /// No description provided for @referrals_sheet_referral_code.
  ///
  /// In en, this message translates to:
  /// **'Referral Code'**
  String get referrals_sheet_referral_code;

  /// No description provided for @referrals_sheet_bind.
  ///
  /// In en, this message translates to:
  /// **'Bind'**
  String get referrals_sheet_bind;

  /// No description provided for @referrals_sheet_your_inviter_code.
  ///
  /// In en, this message translates to:
  /// **'Your Inviter’s Code'**
  String get referrals_sheet_your_inviter_code;

  /// No description provided for @referrals_sheet_info.
  ///
  /// In en, this message translates to:
  /// **'Enter inviter’s 6-digit code (check on his rebate page). The binding is irreversible. Please verify before proceeding.'**
  String get referrals_sheet_info;

  /// No description provided for @referrals_info_1.
  ///
  /// In en, this message translates to:
  /// **'You have joined the SURF Affiliate Program. To view details, please visit the'**
  String get referrals_info_1;

  /// No description provided for @referrals_info_2.
  ///
  /// In en, this message translates to:
  /// **'Referrals Management Dashboard'**
  String get referrals_info_2;

  /// No description provided for @settings_preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get settings_preferences;

  /// No description provided for @settings_preferences_language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settings_preferences_language;

  /// No description provided for @settings_preferences_language_en.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settings_preferences_language_en;

  /// No description provided for @settings_preferences_language_zh.
  ///
  /// In en, this message translates to:
  /// **'简体中文'**
  String get settings_preferences_language_zh;

  /// No description provided for @settings_preferences_language_tl.
  ///
  /// In en, this message translates to:
  /// **'ภาษาไทย'**
  String get settings_preferences_language_tl;

  /// No description provided for @settings_preferences_appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settings_preferences_appearance;

  /// No description provided for @settings_preferences_appearance_dark_mode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get settings_preferences_appearance_dark_mode;

  /// No description provided for @settings_preferences_appearance_light_mode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get settings_preferences_appearance_light_mode;

  /// No description provided for @settings_preferences_appearance_system_mode.
  ///
  /// In en, this message translates to:
  /// **'System Mode'**
  String get settings_preferences_appearance_system_mode;

  /// No description provided for @settings_preferences_appearance_system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settings_preferences_appearance_system;

  /// No description provided for @settings_preferences_appearance_dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settings_preferences_appearance_dark;

  /// No description provided for @settings_preferences_appearance_light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settings_preferences_appearance_light;

  /// No description provided for @settings_preferences_color_preference.
  ///
  /// In en, this message translates to:
  /// **'Color Preference'**
  String get settings_preferences_color_preference;

  /// No description provided for @settings_preferences_color_preference_green_up.
  ///
  /// In en, this message translates to:
  /// **'Green Up/Red Down'**
  String get settings_preferences_color_preference_green_up;

  /// No description provided for @settings_preferences_color_preference_green_down.
  ///
  /// In en, this message translates to:
  /// **'Green Down/Red Up'**
  String get settings_preferences_color_preference_green_down;

  /// No description provided for @settings_security_account_related.
  ///
  /// In en, this message translates to:
  /// **'Account Related'**
  String get settings_security_account_related;

  /// No description provided for @settings_security_logged_in_devices.
  ///
  /// In en, this message translates to:
  /// **'Logged-in Devices'**
  String get settings_security_logged_in_devices;

  /// No description provided for @settings_security_account_related_current_login_device.
  ///
  /// In en, this message translates to:
  /// **'Current Login Device'**
  String get settings_security_account_related_current_login_device;

  /// No description provided for @settings_security_account_related_device_details.
  ///
  /// In en, this message translates to:
  /// **'Device Details'**
  String get settings_security_account_related_device_details;

  /// No description provided for @settings_security_account_related_application.
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get settings_security_account_related_application;

  /// No description provided for @settings_security_account_related_ip_address.
  ///
  /// In en, this message translates to:
  /// **'IP Address'**
  String get settings_security_account_related_ip_address;

  /// No description provided for @settings_security_account_related_location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get settings_security_account_related_location;

  /// No description provided for @settings_security_account_related_login_time.
  ///
  /// In en, this message translates to:
  /// **'Login time'**
  String get settings_security_account_related_login_time;

  /// No description provided for @settings_security_account_related_tip_info.
  ///
  /// In en, this message translates to:
  /// **'Location is estimated based on IP address and may be inaccurate.'**
  String get settings_security_account_related_tip_info;

  /// No description provided for @settings_notification_settings_info.
  ///
  /// In en, this message translates to:
  /// **'Turn on message notifications to receive timely updates on position status and platform updates.'**
  String get settings_notification_settings_info;

  /// No description provided for @settings_notification_settings_position_status.
  ///
  /// In en, this message translates to:
  /// **'Position Status'**
  String get settings_notification_settings_position_status;

  /// No description provided for @settings_notification_settings_position_status_info.
  ///
  /// In en, this message translates to:
  /// **'Notifications for profit/loss status and liquidation'**
  String get settings_notification_settings_position_status_info;

  /// No description provided for @settings_notification_settings_new_listing.
  ///
  /// In en, this message translates to:
  /// **'New Listing'**
  String get settings_notification_settings_new_listing;

  /// No description provided for @settings_notification_settings_new_listing_info.
  ///
  /// In en, this message translates to:
  /// **'Notifications for new listings on IGNIX'**
  String get settings_notification_settings_new_listing_info;

  /// No description provided for @settings_support_telegram.
  ///
  /// In en, this message translates to:
  /// **'Telegram'**
  String get settings_support_telegram;

  /// No description provided for @settings_support_x.
  ///
  /// In en, this message translates to:
  /// **'X'**
  String get settings_support_x;

  /// No description provided for @settings_support_docs.
  ///
  /// In en, this message translates to:
  /// **'Docs'**
  String get settings_support_docs;

  /// No description provided for @settings_support_open_error.
  ///
  /// In en, this message translates to:
  /// **'Unable to open the {value}'**
  String settings_support_open_error(String value);

  /// No description provided for @settings_about_us_terms_of_use.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get settings_about_us_terms_of_use;

  /// No description provided for @settings_about_us_check_update.
  ///
  /// In en, this message translates to:
  /// **'Check Update'**
  String get settings_about_us_check_update;

  /// No description provided for @settings_about_us_check_update_info.
  ///
  /// In en, this message translates to:
  /// **'No new released was found.'**
  String get settings_about_us_check_update_info;

  /// No description provided for @settings_about_us_check_update_ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get settings_about_us_check_update_ok;

  /// No description provided for @settings_network_line.
  ///
  /// In en, this message translates to:
  /// **'Network Line'**
  String get settings_network_line;

  /// No description provided for @settings_network_line_num.
  ///
  /// In en, this message translates to:
  /// **'Network Line {number}'**
  String settings_network_line_num(int number);

  /// No description provided for @settings_line_num.
  ///
  /// In en, this message translates to:
  /// **'Line {number}'**
  String settings_line_num(int number);

  /// No description provided for @stats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get stats;

  /// No description provided for @stats_trade.
  ///
  /// In en, this message translates to:
  /// **'Trade'**
  String get stats_trade;

  /// No description provided for @stats_leaderboard.
  ///
  /// In en, this message translates to:
  /// **'Leaderboard'**
  String get stats_leaderboard;

  /// No description provided for @stats_fee_savings.
  ///
  /// In en, this message translates to:
  /// **'Fee Savings'**
  String get stats_fee_savings;

  /// No description provided for @stats_total_trading_volume.
  ///
  /// In en, this message translates to:
  /// **'Total Trading Volume'**
  String get stats_total_trading_volume;

  /// No description provided for @stats_platform_total_fee_savings.
  ///
  /// In en, this message translates to:
  /// **'Platform Total Fee Savings'**
  String get stats_platform_total_fee_savings;

  /// No description provided for @stats_my_total_fee_savings.
  ///
  /// In en, this message translates to:
  /// **'My Total Fee Savings'**
  String get stats_my_total_fee_savings;

  /// No description provided for @stats_total_traders.
  ///
  /// In en, this message translates to:
  /// **'Total Traders'**
  String get stats_total_traders;

  /// No description provided for @stats_platform_pairs_data.
  ///
  /// In en, this message translates to:
  /// **'Platform Pairs Data'**
  String get stats_platform_pairs_data;

  /// No description provided for @stats_my_pairs_data.
  ///
  /// In en, this message translates to:
  /// **'My Pairs Data'**
  String get stats_my_pairs_data;

  /// No description provided for @stats_total_profit_share.
  ///
  /// In en, this message translates to:
  /// **'Total Profit Share'**
  String get stats_total_profit_share;

  /// No description provided for @stats_effective_fee_rate.
  ///
  /// In en, this message translates to:
  /// **'Effective Fee Rate'**
  String get stats_effective_fee_rate;

  /// No description provided for @stats_daily_trading_volume.
  ///
  /// In en, this message translates to:
  /// **'Daily Trading Volume'**
  String get stats_daily_trading_volume;

  /// No description provided for @stats_daily_traders.
  ///
  /// In en, this message translates to:
  /// **'Daily Traders'**
  String get stats_daily_traders;

  /// No description provided for @stats_highest.
  ///
  /// In en, this message translates to:
  /// **'Highest: {value}'**
  String stats_highest(String value);

  /// No description provided for @stats_lowest.
  ///
  /// In en, this message translates to:
  /// **'Lowest: {value}'**
  String stats_lowest(String value);

  /// No description provided for @stats_data_updated_every_mins.
  ///
  /// In en, this message translates to:
  /// **'Data updated every {value} mins'**
  String stats_data_updated_every_mins(String value);

  /// No description provided for @stats_top_trades.
  ///
  /// In en, this message translates to:
  /// **'Top Trades'**
  String get stats_top_trades;

  /// No description provided for @stats_top_traders.
  ///
  /// In en, this message translates to:
  /// **'Top Traders'**
  String get stats_top_traders;

  /// No description provided for @stats_top_referrers.
  ///
  /// In en, this message translates to:
  /// **'Top Referrers'**
  String get stats_top_referrers;

  /// No description provided for @stats_top_gainers.
  ///
  /// In en, this message translates to:
  /// **'Top Gainers'**
  String get stats_top_gainers;

  /// No description provided for @stats_top_donors.
  ///
  /// In en, this message translates to:
  /// **'Top Donors'**
  String get stats_top_donors;

  /// No description provided for @stats_pnl.
  ///
  /// In en, this message translates to:
  /// **'PNL'**
  String get stats_pnl;

  /// No description provided for @stats_1d.
  ///
  /// In en, this message translates to:
  /// **'1D'**
  String get stats_1d;

  /// No description provided for @stats_7d.
  ///
  /// In en, this message translates to:
  /// **'7D'**
  String get stats_7d;

  /// No description provided for @stats_1m.
  ///
  /// In en, this message translates to:
  /// **'1M'**
  String get stats_1m;

  /// No description provided for @stats_all_time.
  ///
  /// In en, this message translates to:
  /// **'All Time'**
  String get stats_all_time;

  /// No description provided for @stats_rank.
  ///
  /// In en, this message translates to:
  /// **'Rank'**
  String get stats_rank;

  /// No description provided for @stats_user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get stats_user;

  /// No description provided for @stats_pair.
  ///
  /// In en, this message translates to:
  /// **'Pair'**
  String get stats_pair;

  /// No description provided for @stats_leverage.
  ///
  /// In en, this message translates to:
  /// **'Leverage'**
  String get stats_leverage;

  /// No description provided for @stats_size.
  ///
  /// In en, this message translates to:
  /// **'Size (\$)'**
  String get stats_size;

  /// No description provided for @stats_roi.
  ///
  /// In en, this message translates to:
  /// **'ROI'**
  String get stats_roi;

  /// No description provided for @stats_referral_level.
  ///
  /// In en, this message translates to:
  /// **'Referral Level'**
  String get stats_referral_level;

  /// No description provided for @stats_invitees_count.
  ///
  /// In en, this message translates to:
  /// **'Invitees'**
  String get stats_invitees_count;

  /// No description provided for @stats_rebate.
  ///
  /// In en, this message translates to:
  /// **'Rebate'**
  String get stats_rebate;

  /// No description provided for @stats_contest.
  ///
  /// In en, this message translates to:
  /// **'Contest'**
  String get stats_contest;

  /// No description provided for @stats_competition_rules.
  ///
  /// In en, this message translates to:
  /// **'Competition Rules'**
  String get stats_competition_rules;

  /// No description provided for @stats_max_open_interest.
  ///
  /// In en, this message translates to:
  /// **'Max OI (\$)'**
  String get stats_max_open_interest;

  /// No description provided for @stats_avg_entry_price.
  ///
  /// In en, this message translates to:
  /// **'Avg. Entry Price'**
  String get stats_avg_entry_price;

  /// No description provided for @stats_avg_exit_price.
  ///
  /// In en, this message translates to:
  /// **'Avg. Exit Price'**
  String get stats_avg_exit_price;

  /// No description provided for @stats_realized_pnl.
  ///
  /// In en, this message translates to:
  /// **'Realized PNL'**
  String get stats_realized_pnl;

  /// No description provided for @stats_realized_roi.
  ///
  /// In en, this message translates to:
  /// **'Realized ROI%'**
  String get stats_realized_roi;

  /// No description provided for @stats_trading_competition_rules.
  ///
  /// In en, this message translates to:
  /// **'Trading Competition Rules'**
  String get stats_trading_competition_rules;

  /// No description provided for @stats_competition_rules_1.
  ///
  /// In en, this message translates to:
  /// **'Competition Period: Aug 14, 16:00 - Aug 21, 16:00 (UTC+8)'**
  String get stats_competition_rules_1;

  /// No description provided for @stats_competition_rules_2.
  ///
  /// In en, this message translates to:
  /// **'Eligibility for Ranking:'**
  String get stats_competition_rules_2;

  /// No description provided for @stats_competition_rules_22.
  ///
  /// In en, this message translates to:
  /// **'Rankings are based on ROI%'**
  String get stats_competition_rules_22;

  /// No description provided for @stats_competition_rules_23.
  ///
  /// In en, this message translates to:
  /// **'Position margin must be at least 10 USD '**
  String get stats_competition_rules_23;

  /// No description provided for @stats_competition_rules_24.
  ///
  /// In en, this message translates to:
  /// **'Only positions using Isolated Margin mode qualify.'**
  String get stats_competition_rules_24;

  /// No description provided for @stats_competition_rules_25.
  ///
  /// In en, this message translates to:
  /// **'Only fully closed positions will be counted.'**
  String get stats_competition_rules_25;

  /// No description provided for @stats_competition_rules_26.
  ///
  /// In en, this message translates to:
  /// **'Positions with any margin removal during the holding period will be excluded.'**
  String get stats_competition_rules_26;

  /// No description provided for @text_field_please_enter_your.
  ///
  /// In en, this message translates to:
  /// **'Please enter your {value}.'**
  String text_field_please_enter_your(String value);

  /// No description provided for @text_field_empty.
  ///
  /// In en, this message translates to:
  /// **'Empty {value}.'**
  String text_field_empty(String value);

  /// No description provided for @text_field_invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid {value}.'**
  String text_field_invalid(String value);

  /// No description provided for @trade_pair_selector_hint_search_pairs.
  ///
  /// In en, this message translates to:
  /// **'Search Pairs'**
  String get trade_pair_selector_hint_search_pairs;

  /// No description provided for @trade_collateral_selector_hint_search_collateral_type.
  ///
  /// In en, this message translates to:
  /// **'Search Collateral Type'**
  String get trade_collateral_selector_hint_search_collateral_type;

  /// No description provided for @record_record.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get record_record;

  /// No description provided for @record_trade_history.
  ///
  /// In en, this message translates to:
  /// **'Trade History'**
  String get record_trade_history;

  /// No description provided for @record_transaction_history.
  ///
  /// In en, this message translates to:
  /// **'Transaction History'**
  String get record_transaction_history;

  /// No description provided for @open_long.
  ///
  /// In en, this message translates to:
  /// **'Open Long'**
  String get open_long;

  /// No description provided for @close_short.
  ///
  /// In en, this message translates to:
  /// **'Close Short'**
  String get close_short;

  /// No description provided for @open_short.
  ///
  /// In en, this message translates to:
  /// **'Open Short'**
  String get open_short;

  /// No description provided for @close_long.
  ///
  /// In en, this message translates to:
  /// **'Close Long'**
  String get close_long;

  /// No description provided for @position_mode_one_way.
  ///
  /// In en, this message translates to:
  /// **'One-Way'**
  String get position_mode_one_way;

  /// No description provided for @position_mode_hedge.
  ///
  /// In en, this message translates to:
  /// **'Hedge'**
  String get position_mode_hedge;

  /// No description provided for @position_mode_atomic.
  ///
  /// In en, this message translates to:
  /// **'Atomic'**
  String get position_mode_atomic;

  /// No description provided for @order_type_market_order.
  ///
  /// In en, this message translates to:
  /// **'Market Order'**
  String get order_type_market_order;

  /// No description provided for @order_type_limit_order.
  ///
  /// In en, this message translates to:
  /// **'Limit Order'**
  String get order_type_limit_order;

  /// No description provided for @order_type_stop_limit_order.
  ///
  /// In en, this message translates to:
  /// **'Stop Limit Order'**
  String get order_type_stop_limit_order;

  /// No description provided for @order_type_stop_market_order.
  ///
  /// In en, this message translates to:
  /// **'Stop Market Order'**
  String get order_type_stop_market_order;

  /// No description provided for @order_type_trailing_stop_order.
  ///
  /// In en, this message translates to:
  /// **'Trailing Stop Order'**
  String get order_type_trailing_stop_order;

  /// No description provided for @order_type_market.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get order_type_market;

  /// No description provided for @order_type_limit.
  ///
  /// In en, this message translates to:
  /// **'Limit'**
  String get order_type_limit;

  /// No description provided for @order_type_stop_limit.
  ///
  /// In en, this message translates to:
  /// **'Stop Limit'**
  String get order_type_stop_limit;

  /// No description provided for @order_type_stop_market.
  ///
  /// In en, this message translates to:
  /// **'Stop Market'**
  String get order_type_stop_market;

  /// No description provided for @order_type_trailing_stop.
  ///
  /// In en, this message translates to:
  /// **'Trailing Stop'**
  String get order_type_trailing_stop;

  /// No description provided for @order_type_reverse.
  ///
  /// In en, this message translates to:
  /// **'Reverse'**
  String get order_type_reverse;

  /// No description provided for @position_type_isolated.
  ///
  /// In en, this message translates to:
  /// **'Isolated'**
  String get position_type_isolated;

  /// No description provided for @position_type_cross.
  ///
  /// In en, this message translates to:
  /// **'Cross'**
  String get position_type_cross;

  /// No description provided for @fee_mode.
  ///
  /// In en, this message translates to:
  /// **'Fee Mode:'**
  String get fee_mode;

  /// No description provided for @fee_mode_pnl.
  ///
  /// In en, this message translates to:
  /// **'Profit Share'**
  String get fee_mode_pnl;

  /// No description provided for @fee_mode_flat.
  ///
  /// In en, this message translates to:
  /// **'Flat Fee'**
  String get fee_mode_flat;

  /// No description provided for @transaction_type_flat_fee.
  ///
  /// In en, this message translates to:
  /// **'Flat Fee(Open)'**
  String get transaction_type_flat_fee;

  /// No description provided for @transaction_type_margin.
  ///
  /// In en, this message translates to:
  /// **'Margin'**
  String get transaction_type_margin;

  /// No description provided for @transaction_type_funding_fee.
  ///
  /// In en, this message translates to:
  /// **'Funding Fee'**
  String get transaction_type_funding_fee;

  /// No description provided for @transaction_type_share_pnl.
  ///
  /// In en, this message translates to:
  /// **'Profit Share'**
  String get transaction_type_share_pnl;

  /// No description provided for @transaction_type_pnl.
  ///
  /// In en, this message translates to:
  /// **'Realized PNL'**
  String get transaction_type_pnl;

  /// No description provided for @transaction_type_add_margin.
  ///
  /// In en, this message translates to:
  /// **'Add margin'**
  String get transaction_type_add_margin;

  /// No description provided for @transaction_type_sl_fee.
  ///
  /// In en, this message translates to:
  /// **'Stop Loss Fee'**
  String get transaction_type_sl_fee;

  /// No description provided for @transaction_type_remove_margin.
  ///
  /// In en, this message translates to:
  /// **'Remove Margin'**
  String get transaction_type_remove_margin;

  /// No description provided for @transaction_type_add_voucher.
  ///
  /// In en, this message translates to:
  /// **'Add Voucher'**
  String get transaction_type_add_voucher;

  /// No description provided for @transaction_type_slippage_fee.
  ///
  /// In en, this message translates to:
  /// **'Slippage Fee(Open)'**
  String get transaction_type_slippage_fee;

  /// No description provided for @transaction_type_liquidation_fee.
  ///
  /// In en, this message translates to:
  /// **'Liquidation Fee'**
  String get transaction_type_liquidation_fee;

  /// No description provided for @link_desktop_wallet.
  ///
  /// In en, this message translates to:
  /// **'Link Desktop Wallet'**
  String get link_desktop_wallet;

  /// No description provided for @scan_qr_ode.
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get scan_qr_ode;

  /// No description provided for @scan_qr_ode_info.
  ///
  /// In en, this message translates to:
  /// **'Click the scan icon in the top right corner on desktop to generate a QR code to scan.'**
  String get scan_qr_ode_info;

  /// No description provided for @login_successful.
  ///
  /// In en, this message translates to:
  /// **'Login successful!'**
  String get login_successful;

  /// No description provided for @trade_order_market_order.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get trade_order_market_order;

  /// No description provided for @trade_order_limit_order.
  ///
  /// In en, this message translates to:
  /// **'Limit'**
  String get trade_order_limit_order;

  /// No description provided for @trade_open_order_type_position_size.
  ///
  /// In en, this message translates to:
  /// **'Position Size'**
  String get trade_open_order_type_position_size;

  /// No description provided for @trade_open_order_type_collateral.
  ///
  /// In en, this message translates to:
  /// **'Collateral Value'**
  String get trade_open_order_type_collateral;

  /// No description provided for @trade_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get trade_amount;

  /// No description provided for @trade_price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get trade_price;

  /// No description provided for @trade_pnl_selector.
  ///
  /// In en, this message translates to:
  /// **'PNL'**
  String get trade_pnl_selector;

  /// No description provided for @trade_order_submitted_successfully.
  ///
  /// In en, this message translates to:
  /// **'Order submitted successfully!'**
  String get trade_order_submitted_successfully;

  /// No description provided for @trade_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get trade_retry;

  /// No description provided for @trade_tp_sl.
  ///
  /// In en, this message translates to:
  /// **'TP/SL'**
  String get trade_tp_sl;

  /// No description provided for @trade_basic_mode.
  ///
  /// In en, this message translates to:
  /// **'Basic Mode'**
  String get trade_basic_mode;

  /// No description provided for @trade_market.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get trade_market;

  /// No description provided for @trade_usdt.
  ///
  /// In en, this message translates to:
  /// **'USDT'**
  String get trade_usdt;

  /// No description provided for @trade_collateral.
  ///
  /// In en, this message translates to:
  /// **'Collateral'**
  String get trade_collateral;

  /// No description provided for @trade_avl_collateral.
  ///
  /// In en, this message translates to:
  /// **'Avl. Collateral:'**
  String get trade_avl_collateral;

  /// No description provided for @trade_collateral_value.
  ///
  /// In en, this message translates to:
  /// **'Collateral Value:'**
  String get trade_collateral_value;

  /// No description provided for @trade_long.
  ///
  /// In en, this message translates to:
  /// **'Long'**
  String get trade_long;

  /// No description provided for @trade_short.
  ///
  /// In en, this message translates to:
  /// **'Short'**
  String get trade_short;

  /// No description provided for @trade_active_positions.
  ///
  /// In en, this message translates to:
  /// **'Active Positions'**
  String get trade_active_positions;

  /// No description provided for @trade_open_orders.
  ///
  /// In en, this message translates to:
  /// **'Open Orders'**
  String get trade_open_orders;

  /// No description provided for @trade_order_book.
  ///
  /// In en, this message translates to:
  /// **'Order book'**
  String get trade_order_book;

  /// No description provided for @trade_symbol.
  ///
  /// In en, this message translates to:
  /// **'Symbol'**
  String get trade_symbol;

  /// No description provided for @trade_size_leverage.
  ///
  /// In en, this message translates to:
  /// **'Size / Leverage'**
  String get trade_size_leverage;

  /// No description provided for @trade_pnl.
  ///
  /// In en, this message translates to:
  /// **'PNL (\$)'**
  String get trade_pnl;

  /// No description provided for @trade_action.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get trade_action;

  /// No description provided for @trade_reverse.
  ///
  /// In en, this message translates to:
  /// **'Reverse'**
  String get trade_reverse;

  /// No description provided for @trade_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get trade_close;

  /// No description provided for @trade_entry_price.
  ///
  /// In en, this message translates to:
  /// **'Entry Price'**
  String get trade_entry_price;

  /// No description provided for @trade_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get trade_cancel;

  /// No description provided for @trade_settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get trade_settings;

  /// No description provided for @welcome_welcome_to_surf.
  ///
  /// In en, this message translates to:
  /// **'Welcome to IGNIX'**
  String get welcome_welcome_to_surf;

  /// No description provided for @welcome_email_login.
  ///
  /// In en, this message translates to:
  /// **'Email Login'**
  String get welcome_email_login;

  /// No description provided for @welcome_connect_wallet.
  ///
  /// In en, this message translates to:
  /// **'Connect Wallet'**
  String get welcome_connect_wallet;

  /// No description provided for @login_with_email_email_send_failed.
  ///
  /// In en, this message translates to:
  /// **'The email send failed, please try again'**
  String get login_with_email_email_send_failed;

  /// No description provided for @login_with_email_enter_your_email.
  ///
  /// In en, this message translates to:
  /// **'Enter Your Email'**
  String get login_with_email_enter_your_email;

  /// No description provided for @login_with_email_confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get login_with_email_confirm;

  /// No description provided for @login_with_email_privy_info.
  ///
  /// In en, this message translates to:
  /// **'Privy is a decentralized MPC wallet, all assets are self-custodied'**
  String get login_with_email_privy_info;

  /// No description provided for @login_with_verify_email_please_enter_verification_code_1.
  ///
  /// In en, this message translates to:
  /// **'Please enter the verification code'**
  String get login_with_verify_email_please_enter_verification_code_1;

  /// No description provided for @login_with_verify_email_please_enter_verification_code_2.
  ///
  /// In en, this message translates to:
  /// **'Please check '**
  String get login_with_verify_email_please_enter_verification_code_2;

  /// No description provided for @login_with_verify_email_please_enter_verification_code_3.
  ///
  /// In en, this message translates to:
  /// **' for an email from privy.io and enter your code below.'**
  String get login_with_verify_email_please_enter_verification_code_3;

  /// No description provided for @login_with_verify_email_resend_code.
  ///
  /// In en, this message translates to:
  /// **'Resend Code '**
  String get login_with_verify_email_resend_code;

  /// No description provided for @trade_history_realized_pnl.
  ///
  /// In en, this message translates to:
  /// **'Realized PNL'**
  String get trade_history_realized_pnl;

  /// No description provided for @trade_history_state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get trade_history_state;

  /// No description provided for @trade_history_size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get trade_history_size;

  /// No description provided for @trade_history_executed.
  ///
  /// In en, this message translates to:
  /// **'Executed'**
  String get trade_history_executed;

  /// No description provided for @trade_history_type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get trade_history_type;

  /// No description provided for @trade_history_action.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get trade_history_action;

  /// No description provided for @trade_history_execution_price.
  ///
  /// In en, this message translates to:
  /// **'Execution Price'**
  String get trade_history_execution_price;

  /// No description provided for @trade_history_collateral.
  ///
  /// In en, this message translates to:
  /// **'Collateral'**
  String get trade_history_collateral;

  /// No description provided for @trade_history_fee.
  ///
  /// In en, this message translates to:
  /// **'Fee'**
  String get trade_history_fee;

  /// No description provided for @trade_history_funding_fee.
  ///
  /// In en, this message translates to:
  /// **'Funding Fee'**
  String get trade_history_funding_fee;

  /// No description provided for @transaction_history_type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get transaction_history_type;

  /// No description provided for @transaction_history_currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get transaction_history_currency;

  /// No description provided for @transaction_history_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get transaction_history_amount;

  /// No description provided for @version_app_update_required.
  ///
  /// In en, this message translates to:
  /// **'App Update Required!'**
  String get version_app_update_required;

  /// No description provided for @version_not_now.
  ///
  /// In en, this message translates to:
  /// **'Not Now'**
  String get version_not_now;

  /// No description provided for @version_update_web.
  ///
  /// In en, this message translates to:
  /// **'Update in Browser'**
  String get version_update_web;

  /// No description provided for @version_update_app.
  ///
  /// In en, this message translates to:
  /// **'Update in App'**
  String get version_update_app;

  /// No description provided for @version_update_ios.
  ///
  /// In en, this message translates to:
  /// **'Update App'**
  String get version_update_ios;

  /// No description provided for @version_upgrading.
  ///
  /// In en, this message translates to:
  /// **'Upgrading'**
  String get version_upgrading;

  /// No description provided for @version_upgrading_please_wait.
  ///
  /// In en, this message translates to:
  /// **'Upgrading, please wait'**
  String get version_upgrading_please_wait;

  /// No description provided for @version_downloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading...'**
  String get version_downloading;

  /// No description provided for @version_update_failed.
  ///
  /// In en, this message translates to:
  /// **'Update Failed!'**
  String get version_update_failed;

  /// No description provided for @version_update_failed_info.
  ///
  /// In en, this message translates to:
  /// **'File parsing failed. Please download again.'**
  String get version_update_failed_info;

  /// No description provided for @version_re_download.
  ///
  /// In en, this message translates to:
  /// **'Re-download'**
  String get version_re_download;

  /// No description provided for @pullUpToLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Pull up to load more'**
  String get pullUpToLoadMore;

  /// No description provided for @loadFailure.
  ///
  /// In en, this message translates to:
  /// **'Load failure'**
  String get loadFailure;

  /// No description provided for @releaseToLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Release to load more'**
  String get releaseToLoadMore;

  /// No description provided for @updated.
  ///
  /// In en, this message translates to:
  /// **'updated'**
  String get updated;

  /// No description provided for @trade_kline_interval_1s.
  ///
  /// In en, this message translates to:
  /// **'1s'**
  String get trade_kline_interval_1s;

  /// No description provided for @trade_kline_interval_1m.
  ///
  /// In en, this message translates to:
  /// **'1m'**
  String get trade_kline_interval_1m;

  /// No description provided for @trade_kline_interval_5m.
  ///
  /// In en, this message translates to:
  /// **'5m'**
  String get trade_kline_interval_5m;

  /// No description provided for @trade_kline_interval_15m.
  ///
  /// In en, this message translates to:
  /// **'15m'**
  String get trade_kline_interval_15m;

  /// No description provided for @trade_kline_interval_30m.
  ///
  /// In en, this message translates to:
  /// **'30m'**
  String get trade_kline_interval_30m;

  /// No description provided for @trade_kline_interval_1h.
  ///
  /// In en, this message translates to:
  /// **'1H'**
  String get trade_kline_interval_1h;

  /// No description provided for @trade_kline_interval_2h.
  ///
  /// In en, this message translates to:
  /// **'2H'**
  String get trade_kline_interval_2h;

  /// No description provided for @trade_kline_interval_4h.
  ///
  /// In en, this message translates to:
  /// **'4H'**
  String get trade_kline_interval_4h;

  /// No description provided for @trade_kline_interval_6h.
  ///
  /// In en, this message translates to:
  /// **'6H'**
  String get trade_kline_interval_6h;

  /// No description provided for @trade_kline_interval_12h.
  ///
  /// In en, this message translates to:
  /// **'12H'**
  String get trade_kline_interval_12h;

  /// No description provided for @trade_kline_interval_1d.
  ///
  /// In en, this message translates to:
  /// **'1D'**
  String get trade_kline_interval_1d;

  /// No description provided for @trade_kline_interval_3d.
  ///
  /// In en, this message translates to:
  /// **'3D'**
  String get trade_kline_interval_3d;

  /// No description provided for @trade_kline_interval_5d.
  ///
  /// In en, this message translates to:
  /// **'5D'**
  String get trade_kline_interval_5d;

  /// No description provided for @trade_kline_interval_week.
  ///
  /// In en, this message translates to:
  /// **'1W'**
  String get trade_kline_interval_week;

  /// No description provided for @trade_kline_select_granularity.
  ///
  /// In en, this message translates to:
  /// **'Select Granularity'**
  String get trade_kline_select_granularity;

  /// No description provided for @trade_kline_select_granularity_more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get trade_kline_select_granularity_more;

  /// No description provided for @trade_kline_time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get trade_kline_time;

  /// No description provided for @trade_kline_open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get trade_kline_open;

  /// No description provided for @trade_kline_high.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get trade_kline_high;

  /// No description provided for @trade_kline_low.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get trade_kline_low;

  /// No description provided for @trade_kline_change_amount.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get trade_kline_change_amount;

  /// No description provided for @trade_kline_change_percent.
  ///
  /// In en, this message translates to:
  /// **'Change(%)'**
  String get trade_kline_change_percent;

  /// No description provided for @trade_kline_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get trade_kline_close;

  /// No description provided for @trade_position_detail_pnl_roe.
  ///
  /// In en, this message translates to:
  /// **'PNL(ROE%)'**
  String get trade_position_detail_pnl_roe;

  /// No description provided for @trade_position_detail_size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get trade_position_detail_size;

  /// No description provided for @trade_position_detail_collateral.
  ///
  /// In en, this message translates to:
  /// **'Collateral'**
  String get trade_position_detail_collateral;

  /// No description provided for @trade_position_detail_tp_sl.
  ///
  /// In en, this message translates to:
  /// **'TP/SL'**
  String get trade_position_detail_tp_sl;

  /// No description provided for @trade_position_detail_entry_price.
  ///
  /// In en, this message translates to:
  /// **'Entry Price'**
  String get trade_position_detail_entry_price;

  /// No description provided for @trade_position_detail_funding_fee.
  ///
  /// In en, this message translates to:
  /// **'Funding Fee'**
  String get trade_position_detail_funding_fee;

  /// No description provided for @trade_position_detail_index_price.
  ///
  /// In en, this message translates to:
  /// **'Index Price'**
  String get trade_position_detail_index_price;

  /// No description provided for @trade_position_detail_liq_price.
  ///
  /// In en, this message translates to:
  /// **'Liq. Price'**
  String get trade_position_detail_liq_price;

  /// No description provided for @trade_position_detail_reverse.
  ///
  /// In en, this message translates to:
  /// **'Reverse'**
  String get trade_position_detail_reverse;

  /// No description provided for @trade_position_detail_market.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get trade_position_detail_market;

  /// No description provided for @trade_position_detail_share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get trade_position_detail_share;

  /// No description provided for @trade_share_position_entry_price.
  ///
  /// In en, this message translates to:
  /// **'Entry Price'**
  String get trade_share_position_entry_price;

  /// No description provided for @trade_share_position_current_price.
  ///
  /// In en, this message translates to:
  /// **'Current Price'**
  String get trade_share_position_current_price;

  /// No description provided for @trade_share_position_execution_price.
  ///
  /// In en, this message translates to:
  /// **'Execution Price'**
  String get trade_share_position_execution_price;

  /// No description provided for @trade_share_position_collateral_asset.
  ///
  /// In en, this message translates to:
  /// **'Collateral Asset'**
  String get trade_share_position_collateral_asset;

  /// No description provided for @trade_share_position_referral_code.
  ///
  /// In en, this message translates to:
  /// **'Referral Code: '**
  String get trade_share_position_referral_code;

  /// No description provided for @trade_share_position_trade_with_0_fees_on_surf.
  ///
  /// In en, this message translates to:
  /// **'Trade with 0 fees on IGNIX!'**
  String get trade_share_position_trade_with_0_fees_on_surf;

  /// No description provided for @trade_share_position_download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get trade_share_position_download;

  /// No description provided for @trade_share_position_download_image_permission_denied.
  ///
  /// In en, this message translates to:
  /// **'Download image permission denied'**
  String get trade_share_position_download_image_permission_denied;

  /// No description provided for @trade_share_position_download_image_success.
  ///
  /// In en, this message translates to:
  /// **'Download image successfully'**
  String get trade_share_position_download_image_success;

  /// No description provided for @trade_share_position_share_failed.
  ///
  /// In en, this message translates to:
  /// **'Share failed'**
  String get trade_share_position_share_failed;

  /// No description provided for @trade_share_position_share_image.
  ///
  /// In en, this message translates to:
  /// **'Share Image'**
  String get trade_share_position_share_image;

  /// No description provided for @trade_share_position_long.
  ///
  /// In en, this message translates to:
  /// **'LONG'**
  String get trade_share_position_long;

  /// No description provided for @trade_share_position_short.
  ///
  /// In en, this message translates to:
  /// **'SHORT'**
  String get trade_share_position_short;

  /// No description provided for @trade_share_position_pnl_share.
  ///
  /// In en, this message translates to:
  /// **'PNL Share'**
  String get trade_share_position_pnl_share;

  /// No description provided for @trade_update_open_order_tp_sl.
  ///
  /// In en, this message translates to:
  /// **'Update TP/SL'**
  String get trade_update_open_order_tp_sl;

  /// No description provided for @trade_update_open_order_tp_sl_price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get trade_update_open_order_tp_sl_price;

  /// No description provided for @trade_update_open_order_tp_sl_take_profit.
  ///
  /// In en, this message translates to:
  /// **'Take profit'**
  String get trade_update_open_order_tp_sl_take_profit;

  /// No description provided for @trade_update_open_order_tp_sl_pnl.
  ///
  /// In en, this message translates to:
  /// **'PNL'**
  String get trade_update_open_order_tp_sl_pnl;

  /// No description provided for @trade_update_open_order_tp_sl_est_profit.
  ///
  /// In en, this message translates to:
  /// **'Est. Profit'**
  String get trade_update_open_order_tp_sl_est_profit;

  /// No description provided for @trade_update_open_order_tp_sl_trigger_price.
  ///
  /// In en, this message translates to:
  /// **'Trigger Price'**
  String get trade_update_open_order_tp_sl_trigger_price;

  /// No description provided for @trade_update_open_order_tp_sl_stop_loss.
  ///
  /// In en, this message translates to:
  /// **'Stop Loss'**
  String get trade_update_open_order_tp_sl_stop_loss;

  /// No description provided for @trade_update_open_order_tp_sl_est_loss.
  ///
  /// In en, this message translates to:
  /// **'Est. Loss'**
  String get trade_update_open_order_tp_sl_est_loss;

  /// No description provided for @trade_update_open_order_tp_sl_clear_all.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get trade_update_open_order_tp_sl_clear_all;

  /// No description provided for @trade_update_open_order_tp_sl_remove_tp_sl_order.
  ///
  /// In en, this message translates to:
  /// **'To remove TP/SL order, clear the price and click the \"Confirm\" button.'**
  String get trade_update_open_order_tp_sl_remove_tp_sl_order;

  /// No description provided for @trade_update_open_order_tp_sl_index_price.
  ///
  /// In en, this message translates to:
  /// **'Index Price'**
  String get trade_update_open_order_tp_sl_index_price;

  /// No description provided for @trade_update_open_order_tp_sl_take_profit_price_for_this_trade_should_be.
  ///
  /// In en, this message translates to:
  /// **'Take Profit Price for this trade should be'**
  String
      get trade_update_open_order_tp_sl_take_profit_price_for_this_trade_should_be;

  /// No description provided for @trade_update_open_order_tp_sl_higher.
  ///
  /// In en, this message translates to:
  /// **'higher'**
  String get trade_update_open_order_tp_sl_higher;

  /// No description provided for @trade_update_open_order_tp_sl_lower.
  ///
  /// In en, this message translates to:
  /// **'lower'**
  String get trade_update_open_order_tp_sl_lower;

  /// No description provided for @trade_update_open_order_tp_sl_stop_loss_price_for_this_trade_should_be.
  ///
  /// In en, this message translates to:
  /// **'Stop Loss Price for this trade should be'**
  String
      get trade_update_open_order_tp_sl_stop_loss_price_for_this_trade_should_be;

  /// No description provided for @trade_update_open_order_tp_sl_confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get trade_update_open_order_tp_sl_confirm;

  /// No description provided for @trade_adjust_leverage.
  ///
  /// In en, this message translates to:
  /// **'Adjust Leverage'**
  String get trade_adjust_leverage;

  /// No description provided for @trade_adjust_leverage_hint_text_leverage.
  ///
  /// In en, this message translates to:
  /// **'Leverage'**
  String get trade_adjust_leverage_hint_text_leverage;

  /// No description provided for @trade_adjust_leverage_clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get trade_adjust_leverage_clear;

  /// No description provided for @trade_adjust_leverage_confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get trade_adjust_leverage_confirm;

  /// No description provided for @trade_basic_mode_open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get trade_basic_mode_open;

  /// No description provided for @trade_basic_mode_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get trade_basic_mode_close;

  /// No description provided for @trade_basic_mode_order_detail.
  ///
  /// In en, this message translates to:
  /// **'Order Detail'**
  String get trade_basic_mode_order_detail;

  /// No description provided for @trade_basic_mode_position_size.
  ///
  /// In en, this message translates to:
  /// **'Position Size'**
  String get trade_basic_mode_position_size;

  /// No description provided for @trade_basic_mode_collateral_amount.
  ///
  /// In en, this message translates to:
  /// **'Collateral Amount'**
  String get trade_basic_mode_collateral_amount;

  /// No description provided for @trade_basic_mode_fee.
  ///
  /// In en, this message translates to:
  /// **'Fee({coinName})'**
  String trade_basic_mode_fee(String coinName);

  /// No description provided for @trade_basic_mode_flat_fee.
  ///
  /// In en, this message translates to:
  /// **'Flat Fee({coinName})'**
  String trade_basic_mode_flat_fee(String coinName);

  /// No description provided for @trade_basic_mode_slippage_fee.
  ///
  /// In en, this message translates to:
  /// **'Slippage({coinName})'**
  String trade_basic_mode_slippage_fee(String coinName);

  /// No description provided for @trade_basic_mode_cross_margin_review.
  ///
  /// In en, this message translates to:
  /// **'Cross Margin Review'**
  String get trade_basic_mode_cross_margin_review;

  /// No description provided for @trade_basic_mode_cross_margin_equity.
  ///
  /// In en, this message translates to:
  /// **'Cross Margin Equity'**
  String get trade_basic_mode_cross_margin_equity;

  /// No description provided for @trade_basic_mode_cross_margin_upnl.
  ///
  /// In en, this message translates to:
  /// **'Cross Margin UPnL'**
  String get trade_basic_mode_cross_margin_upnl;

  /// No description provided for @trade_basic_mode_cross_margin_leverage.
  ///
  /// In en, this message translates to:
  /// **'Cross Margin Leverage'**
  String get trade_basic_mode_cross_margin_leverage;

  /// No description provided for @trade_basic_mode_margin_health.
  ///
  /// In en, this message translates to:
  /// **'Margin Health'**
  String get trade_basic_mode_margin_health;

  /// No description provided for @trade_basic_mode_available_collateral.
  ///
  /// In en, this message translates to:
  /// **'Avl. Collateral:'**
  String get trade_basic_mode_available_collateral;

  /// No description provided for @trade_basic_mode_collateral_value.
  ///
  /// In en, this message translates to:
  /// **'Collateral Value:'**
  String get trade_basic_mode_collateral_value;

  /// No description provided for @trade_basic_mode_tp_sl.
  ///
  /// In en, this message translates to:
  /// **'TP/SL'**
  String get trade_basic_mode_tp_sl;

  /// No description provided for @trade_basic_mode_take_profit.
  ///
  /// In en, this message translates to:
  /// **'Take Profit'**
  String get trade_basic_mode_take_profit;

  /// No description provided for @trade_basic_mode_price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get trade_basic_mode_price;

  /// No description provided for @trade_basic_mode_pnl.
  ///
  /// In en, this message translates to:
  /// **'PNL'**
  String get trade_basic_mode_pnl;

  /// No description provided for @trade_basic_mode_long_price.
  ///
  /// In en, this message translates to:
  /// **'Long(Price):'**
  String get trade_basic_mode_long_price;

  /// No description provided for @trade_basic_mode_short_price.
  ///
  /// In en, this message translates to:
  /// **'Short(Price):'**
  String get trade_basic_mode_short_price;

  /// No description provided for @trade_basic_mode_stop_loss.
  ///
  /// In en, this message translates to:
  /// **'Stop Loss'**
  String get trade_basic_mode_stop_loss;

  /// No description provided for @trade_basic_mode_long_pnl.
  ///
  /// In en, this message translates to:
  /// **'Long(PNL):'**
  String get trade_basic_mode_long_pnl;

  /// No description provided for @trade_basic_mode_short_pnl.
  ///
  /// In en, this message translates to:
  /// **'Short(PNL):'**
  String get trade_basic_mode_short_pnl;

  /// No description provided for @trade_basic_mode_open_long.
  ///
  /// In en, this message translates to:
  /// **'Long'**
  String get trade_basic_mode_open_long;

  /// No description provided for @trade_basic_mode_open_short.
  ///
  /// In en, this message translates to:
  /// **'Short'**
  String get trade_basic_mode_open_short;

  /// No description provided for @trade_basic_mode_max.
  ///
  /// In en, this message translates to:
  /// **'MAX'**
  String get trade_basic_mode_max;

  /// No description provided for @trade_basic_mode_available.
  ///
  /// In en, this message translates to:
  /// **'Available:'**
  String get trade_basic_mode_available;

  /// No description provided for @trade_basic_mode_close_long.
  ///
  /// In en, this message translates to:
  /// **'Close Long'**
  String get trade_basic_mode_close_long;

  /// No description provided for @trade_basic_mode_close_short.
  ///
  /// In en, this message translates to:
  /// **'Close Short'**
  String get trade_basic_mode_close_short;

  /// No description provided for @trade_adjust_collateral.
  ///
  /// In en, this message translates to:
  /// **'Adjust Collateral'**
  String get trade_adjust_collateral;

  /// No description provided for @trade_adjust_collateral_add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get trade_adjust_collateral_add;

  /// No description provided for @trade_adjust_collateral_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get trade_adjust_collateral_remove;

  /// No description provided for @trade_adjust_collateral_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get trade_adjust_collateral_amount;

  /// No description provided for @trade_adjust_collateral_addable.
  ///
  /// In en, this message translates to:
  /// **'Addable'**
  String get trade_adjust_collateral_addable;

  /// No description provided for @trade_adjust_collateral_removable.
  ///
  /// In en, this message translates to:
  /// **'Removable'**
  String get trade_adjust_collateral_removable;

  /// No description provided for @trade_adjust_collateral_collateral.
  ///
  /// In en, this message translates to:
  /// **'Collateral'**
  String get trade_adjust_collateral_collateral;

  /// No description provided for @trade_adjust_collateral_leverage.
  ///
  /// In en, this message translates to:
  /// **'Leverage'**
  String get trade_adjust_collateral_leverage;

  /// No description provided for @trade_adjust_collateral_cost.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get trade_adjust_collateral_cost;

  /// No description provided for @trade_adjust_collateral_receive.
  ///
  /// In en, this message translates to:
  /// **'Receive'**
  String get trade_adjust_collateral_receive;

  /// No description provided for @trade_update_position_tp_sl.
  ///
  /// In en, this message translates to:
  /// **'Update TP/SL'**
  String get trade_update_position_tp_sl;

  /// No description provided for @trade_update_position_tp_sl_take_profit.
  ///
  /// In en, this message translates to:
  /// **'Take profit'**
  String get trade_update_position_tp_sl_take_profit;

  /// No description provided for @trade_update_position_tp_sl_price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get trade_update_position_tp_sl_price;

  /// No description provided for @trade_update_position_tp_sl_pnl.
  ///
  /// In en, this message translates to:
  /// **'PNL'**
  String get trade_update_position_tp_sl_pnl;

  /// No description provided for @trade_update_position_tp_sl_est_profit.
  ///
  /// In en, this message translates to:
  /// **'Est. Profit'**
  String get trade_update_position_tp_sl_est_profit;

  /// No description provided for @trade_update_position_tp_sl_trigger_price.
  ///
  /// In en, this message translates to:
  /// **'Trigger Price'**
  String get trade_update_position_tp_sl_trigger_price;

  /// No description provided for @trade_update_position_tp_sl_stop_loss.
  ///
  /// In en, this message translates to:
  /// **'Stop Loss'**
  String get trade_update_position_tp_sl_stop_loss;

  /// No description provided for @trade_update_position_tp_sl_est_loss.
  ///
  /// In en, this message translates to:
  /// **'Est. Loss'**
  String get trade_update_position_tp_sl_est_loss;

  /// No description provided for @trade_update_position_tp_sl_clear_all.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get trade_update_position_tp_sl_clear_all;

  /// No description provided for @trade_update_position_tp_sl_clear_all_description.
  ///
  /// In en, this message translates to:
  /// **'To remove TP/SL order, clear the price and click the \"Confirm\" button.'**
  String get trade_update_position_tp_sl_clear_all_description;

  /// No description provided for @trade_update_position_tp_sl_index_price.
  ///
  /// In en, this message translates to:
  /// **'Index Price'**
  String get trade_update_position_tp_sl_index_price;

  /// No description provided for @trade_update_position_tp_sl_liq_price.
  ///
  /// In en, this message translates to:
  /// **'Liq. Price'**
  String get trade_update_position_tp_sl_liq_price;

  /// No description provided for @trade_update_position_tp_sl_confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get trade_update_position_tp_sl_confirm;

  /// No description provided for @trade_margin_mode.
  ///
  /// In en, this message translates to:
  /// **'Margin Mode'**
  String get trade_margin_mode;

  /// No description provided for @trade_margin_mode_cross.
  ///
  /// In en, this message translates to:
  /// **'Cross'**
  String get trade_margin_mode_cross;

  /// No description provided for @trade_margin_mode_cross_description.
  ///
  /// In en, this message translates to:
  /// **'All positions under the same margin asset share the margin balance. If the margin health value falls below 1, all the available balance of the margin asset and all positions under the same margin asset will be liquidated.'**
  String get trade_margin_mode_cross_description;

  /// No description provided for @trade_margin_mode_isolated.
  ///
  /// In en, this message translates to:
  /// **'Isolate'**
  String get trade_margin_mode_isolated;

  /// No description provided for @trade_margin_mode_isolated_description.
  ///
  /// In en, this message translates to:
  /// **'The required margin is deducted directly from the margin balance when opening a position. Liquidation would be triggered when the latest price of a long position falls below the liquidation price or the latest price of a short position rises above the liquidation price.'**
  String get trade_margin_mode_isolated_description;

  /// No description provided for @trade_failure_collateral_need_enter.
  ///
  /// In en, this message translates to:
  /// **'Collateral need enter'**
  String get trade_failure_collateral_need_enter;

  /// No description provided for @trade_failure_insufficient_balance.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance'**
  String get trade_failure_insufficient_balance;

  /// No description provided for @trade_failure_limit_order_need_enter_price.
  ///
  /// In en, this message translates to:
  /// **'Limit need enter price'**
  String get trade_failure_limit_order_need_enter_price;

  /// No description provided for @trade_failure_submit_open_order.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit open order'**
  String get trade_failure_submit_open_order;

  /// No description provided for @trade_success_submit_open_order.
  ///
  /// In en, this message translates to:
  /// **'Open order submitted successfully'**
  String get trade_success_submit_open_order;

  /// No description provided for @trade_failure_submit_close_order.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit close order'**
  String get trade_failure_submit_close_order;

  /// No description provided for @trade_failure_no_position_for_close.
  ///
  /// In en, this message translates to:
  /// **'No position for close'**
  String get trade_failure_no_position_for_close;

  /// No description provided for @trade_failure_fee_mode_no_switch.
  ///
  /// In en, this message translates to:
  /// **'Your account has open positions in {mode} Mode. Close all positions before switching.'**
  String trade_failure_fee_mode_no_switch(String mode);

  /// No description provided for @trade_failure_position_mode_no_switch.
  ///
  /// In en, this message translates to:
  /// **'Your account has open positions in {mode} Mode. Close all positions before switching.'**
  String trade_failure_position_mode_no_switch(String mode);

  /// No description provided for @trade_open_order_details.
  ///
  /// In en, this message translates to:
  /// **'Open Order Details'**
  String get trade_open_order_details;

  /// No description provided for @trade_success_update_tp_sl.
  ///
  /// In en, this message translates to:
  /// **'TPSL updated successfully!'**
  String get trade_success_update_tp_sl;

  /// No description provided for @trade_success_submit_close_order.
  ///
  /// In en, this message translates to:
  /// **'Order submitted successfully!'**
  String get trade_success_submit_close_order;

  /// No description provided for @trade_open_order_details_type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get trade_open_order_details_type;

  /// No description provided for @trade_open_order_details_direction.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get trade_open_order_details_direction;

  /// No description provided for @trade_open_order_details_open_long.
  ///
  /// In en, this message translates to:
  /// **'Open Long'**
  String get trade_open_order_details_open_long;

  /// No description provided for @trade_open_order_details_open_short.
  ///
  /// In en, this message translates to:
  /// **'Open Short'**
  String get trade_open_order_details_open_short;

  /// No description provided for @trade_open_order_details_size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get trade_open_order_details_size;

  /// No description provided for @trade_open_order_details_collateral.
  ///
  /// In en, this message translates to:
  /// **'Collateral'**
  String get trade_open_order_details_collateral;

  /// No description provided for @trade_open_order_details_ask_price.
  ///
  /// In en, this message translates to:
  /// **'Ask Price'**
  String get trade_open_order_details_ask_price;

  /// No description provided for @trade_open_order_details_tp_sl.
  ///
  /// In en, this message translates to:
  /// **'TP/SL'**
  String get trade_open_order_details_tp_sl;

  /// No description provided for @trade_open_order_details_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get trade_open_order_details_cancel;

  /// No description provided for @trade_position_mode.
  ///
  /// In en, this message translates to:
  /// **'Position Mode'**
  String get trade_position_mode;

  /// No description provided for @trade_position_mode_one_way.
  ///
  /// In en, this message translates to:
  /// **'One-Way'**
  String get trade_position_mode_one_way;

  /// No description provided for @trade_position_mode_one_way_description.
  ///
  /// In en, this message translates to:
  /// **'In One-way Mode, a symbol only supports holding a position in one direction.'**
  String get trade_position_mode_one_way_description;

  /// No description provided for @trade_position_mode_hedge.
  ///
  /// In en, this message translates to:
  /// **'Hedge'**
  String get trade_position_mode_hedge;

  /// No description provided for @trade_position_mode_hedge_description.
  ///
  /// In en, this message translates to:
  /// **'In Hedge Mode, a symbol supports simultaneously holding long position and short position.'**
  String get trade_position_mode_hedge_description;

  /// No description provided for @trade_position_mode_atomic.
  ///
  /// In en, this message translates to:
  /// **'Atomic'**
  String get trade_position_mode_atomic;

  /// No description provided for @trade_position_mode_atomic_description.
  ///
  /// In en, this message translates to:
  /// **'In Atomic Mode each opening order will form an independent position.'**
  String get trade_position_mode_atomic_description;

  /// No description provided for @trade_price_info_24h_volume.
  ///
  /// In en, this message translates to:
  /// **'24h Volume:'**
  String get trade_price_info_24h_volume;

  /// No description provided for @trade_price_info_funding.
  ///
  /// In en, this message translates to:
  /// **'Funding:'**
  String get trade_price_info_funding;

  /// No description provided for @trade_price_info_countdown.
  ///
  /// In en, this message translates to:
  /// **'Countdown:'**
  String get trade_price_info_countdown;

  /// No description provided for @error_oops_something_went_wrong.
  ///
  /// In en, this message translates to:
  /// **'Oops! Something went wrong.'**
  String get error_oops_something_went_wrong;

  /// No description provided for @error_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get error_retry;

  /// No description provided for @trade_active_position_failure_submit_close_order.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit close order'**
  String get trade_active_position_failure_submit_close_order;

  /// No description provided for @trade_active_position_success_submit_close_order.
  ///
  /// In en, this message translates to:
  /// **'Close order submitted successfully'**
  String get trade_active_position_success_submit_close_order;

  /// No description provided for @trade_active_position_failure_submit_reverse_order.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit reverse order'**
  String get trade_active_position_failure_submit_reverse_order;

  /// No description provided for @trade_active_position_success_submit_reverse_order.
  ///
  /// In en, this message translates to:
  /// **'Reverse order submitted successfully'**
  String get trade_active_position_success_submit_reverse_order;

  /// No description provided for @trade_open_order_failure_cancel_order.
  ///
  /// In en, this message translates to:
  /// **'Failed to cancel order'**
  String get trade_open_order_failure_cancel_order;

  /// No description provided for @trade_open_order_success_cancel_order.
  ///
  /// In en, this message translates to:
  /// **'Cancel order successfully'**
  String get trade_open_order_success_cancel_order;

  /// No description provided for @transaction_history_learn_more.
  ///
  /// In en, this message translates to:
  /// **'Learn More >'**
  String get transaction_history_learn_more;

  /// No description provided for @adv_surf_trading_competition.
  ///
  /// In en, this message translates to:
  /// **'IGNIX Trading Competition'**
  String get adv_surf_trading_competition;

  /// No description provided for @adv_surf_trading_competition_info.
  ///
  /// In en, this message translates to:
  /// **'Trading Competition in Progress! Join with over 10 USDT collateral.'**
  String get adv_surf_trading_competition_info;

  /// No description provided for @adv_campaign.
  ///
  /// In en, this message translates to:
  /// **'Campaign'**
  String get adv_campaign;

  /// No description provided for @adv_surf_rewards_campagin.
  ///
  /// In en, this message translates to:
  /// **'IGNIX Rewards Campagin'**
  String get adv_surf_rewards_campagin;

  /// No description provided for @adv_surf_rewards_campagin_info.
  ///
  /// In en, this message translates to:
  /// **'IGNIX’s Rewards Campaign Are Live! Complete tasks to earn up {value} USDT in trial funds.'**
  String adv_surf_rewards_campagin_info(String value);

  /// No description provided for @adv_my_tasks.
  ///
  /// In en, this message translates to:
  /// **'My Tasks'**
  String get adv_my_tasks;

  /// No description provided for @adv_distributed.
  ///
  /// In en, this message translates to:
  /// **'Distributed'**
  String get adv_distributed;

  /// No description provided for @adv_progress_deposit.
  ///
  /// In en, this message translates to:
  /// **'Progress (Deposit):'**
  String get adv_progress_deposit;

  /// No description provided for @adv_progress_volume.
  ///
  /// In en, this message translates to:
  /// **'Progress (Volume):'**
  String get adv_progress_volume;

  /// No description provided for @adv_pending_completion.
  ///
  /// In en, this message translates to:
  /// **'Pending Completion...'**
  String get adv_pending_completion;

  /// No description provided for @adv_task.
  ///
  /// In en, this message translates to:
  /// **'Total deposit ≥{value1} USDT → Get {value2} USDT in trial funds.'**
  String adv_task(String value1, String value2);

  /// No description provided for @adv_task_2.
  ///
  /// In en, this message translates to:
  /// **'Total deposit ≥{value1} USDT + a valid transaction → Get {value2} USDT in trial funds.'**
  String adv_task_2(String value1, String value2);

  /// No description provided for @adv_task_3.
  ///
  /// In en, this message translates to:
  /// **'Total deposit ≥{value1} USDT + \${value2} valid trading volume → Get {value3} USDT in trial funds.'**
  String adv_task_3(String value1, String value2, String value3);

  /// No description provided for @adv_reward_terms.
  ///
  /// In en, this message translates to:
  /// **'Reward Terms'**
  String get adv_reward_terms;

  /// No description provided for @adv_eligibility.
  ///
  /// In en, this message translates to:
  /// **'Eligibility: '**
  String get adv_eligibility;

  /// No description provided for @adv_event_period.
  ///
  /// In en, this message translates to:
  /// **'Event Period: '**
  String get adv_event_period;

  /// No description provided for @adv_trial_funds_distribution.
  ///
  /// In en, this message translates to:
  /// **'Trial Funds Distribution:'**
  String get adv_trial_funds_distribution;

  /// No description provided for @adv_valid_trading_volume_definition.
  ///
  /// In en, this message translates to:
  /// **'Valid Trading Volume Definition:'**
  String get adv_valid_trading_volume_definition;

  /// No description provided for @adv_trial_funds_usage.
  ///
  /// In en, this message translates to:
  /// **'Trial Funds Usage:'**
  String get adv_trial_funds_usage;

  /// No description provided for @adv_eligibility_info.
  ///
  /// In en, this message translates to:
  /// **'All IGNIX User.'**
  String get adv_eligibility_info;

  /// No description provided for @adv_trial_funds_distribution_info.
  ///
  /// In en, this message translates to:
  /// **'Rewards will be distributed on a per-task basis. Upon completing designated tasks, trial funds will be automatically credited to your account balance.'**
  String get adv_trial_funds_distribution_info;

  /// No description provided for @adv_valid_trading_volume_definition_info.
  ///
  /// In en, this message translates to:
  /// **'Profit Share Fee Mode: Only trades with >0.1% asset volatility per transaction'**
  String get adv_valid_trading_volume_definition_info;

  /// No description provided for @adv_valid_trading_volume_definition_info_2.
  ///
  /// In en, this message translates to:
  /// **'Flat Fee Mode: All trades are considered valid'**
  String get adv_valid_trading_volume_definition_info_2;

  /// No description provided for @adv_trial_funds_usage_info_1.
  ///
  /// In en, this message translates to:
  /// **'Only be used as collateral in perp trading'**
  String get adv_trial_funds_usage_info_1;

  /// No description provided for @adv_trial_funds_usage_info_2.
  ///
  /// In en, this message translates to:
  /// **'Upon position closure:'**
  String get adv_trial_funds_usage_info_2;

  /// No description provided for @adv_trial_funds_usage_info_3.
  ///
  /// In en, this message translates to:
  /// **'✓ Used trial funds will be burned'**
  String get adv_trial_funds_usage_info_3;

  /// No description provided for @adv_trial_funds_usage_info_4.
  ///
  /// In en, this message translates to:
  /// **'✓ Profits (if any) are withdrawable'**
  String get adv_trial_funds_usage_info_4;

  /// No description provided for @network_latency_error.
  ///
  /// In en, this message translates to:
  /// **'Network Line Switch Reminder'**
  String get network_latency_error;

  /// No description provided for @network_latency_error_info.
  ///
  /// In en, this message translates to:
  /// **'Your current network route is experiencing latency ({latency} ms), which may affect your trading experience. Please switch to the optimal network route.'**
  String network_latency_error_info(String latency);

  /// No description provided for @network_latency_ok.
  ///
  /// In en, this message translates to:
  /// **'Switch to Optimal Network Line'**
  String get network_latency_ok;

  /// No description provided for @roi_calculator_dialog_title.
  ///
  /// In en, this message translates to:
  /// **'A variable fee was charged as a fraction of profits upon closing the trade'**
  String get roi_calculator_dialog_title;

  /// No description provided for @roi_calculator_dialog_desc_1.
  ///
  /// In en, this message translates to:
  /// **'Check '**
  String get roi_calculator_dialog_desc_1;

  /// No description provided for @roi_calculator_dialog_desc_2.
  ///
  /// In en, this message translates to:
  /// **'ROI Calculator'**
  String get roi_calculator_dialog_desc_2;

  /// No description provided for @roi_calculator_dialog_desc_3.
  ///
  /// In en, this message translates to:
  /// **' for more details'**
  String get roi_calculator_dialog_desc_3;

  /// No description provided for @roi_calculator_dialog_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get roi_calculator_dialog_close;

  /// No description provided for @trade_position_detail_no_found_position.
  ///
  /// In en, this message translates to:
  /// **'No found position({positionId})'**
  String trade_position_detail_no_found_position(String positionId);

  /// No description provided for @trade_position_detail_failure_submit_tpsl.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit TP/SL'**
  String get trade_position_detail_failure_submit_tpsl;

  /// No description provided for @trade_position_detail_success_submit_tpsl.
  ///
  /// In en, this message translates to:
  /// **'TP/SL submitted successfully'**
  String get trade_position_detail_success_submit_tpsl;

  /// No description provided for @trade_position_detail_failure_submit_add_collateral.
  ///
  /// In en, this message translates to:
  /// **'Failed to add margin'**
  String get trade_position_detail_failure_submit_add_collateral;

  /// No description provided for @trade_position_detail_success_submit_add_collateral.
  ///
  /// In en, this message translates to:
  /// **'Margin added successfully'**
  String get trade_position_detail_success_submit_add_collateral;

  /// No description provided for @trade_position_detail_failure_submit_remove_collateral.
  ///
  /// In en, this message translates to:
  /// **'Failed to remove margin'**
  String get trade_position_detail_failure_submit_remove_collateral;

  /// No description provided for @trade_position_detail_success_submit_remove_collateral.
  ///
  /// In en, this message translates to:
  /// **'Margin removed successfully'**
  String get trade_position_detail_success_submit_remove_collateral;

  /// No description provided for @trade_position_detail_failure_submit_reverse_position.
  ///
  /// In en, this message translates to:
  /// **'Failed to reverse position'**
  String get trade_position_detail_failure_submit_reverse_position;

  /// No description provided for @trade_position_detail_success_submit_reverse_position.
  ///
  /// In en, this message translates to:
  /// **'Position reversed successfully'**
  String get trade_position_detail_success_submit_reverse_position;

  /// No description provided for @trade_position_detail_failure_submit_close_position.
  ///
  /// In en, this message translates to:
  /// **'Failed to close position'**
  String get trade_position_detail_failure_submit_close_position;

  /// No description provided for @trade_position_detail_success_submit_close_position.
  ///
  /// In en, this message translates to:
  /// **'Position closed successfully'**
  String get trade_position_detail_success_submit_close_position;

  /// No description provided for @trade_position_detail_failure_submit_limit_close.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit limit close'**
  String get trade_position_detail_failure_submit_limit_close;

  /// No description provided for @trade_position_detail_success_submit_limit_close.
  ///
  /// In en, this message translates to:
  /// **'Limit close submitted successfully'**
  String get trade_position_detail_success_submit_limit_close;

  /// No description provided for @trade_limit_close_position.
  ///
  /// In en, this message translates to:
  /// **'Limit Close Position'**
  String get trade_limit_close_position;

  /// No description provided for @trade_adjust_leverage_max.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get trade_adjust_leverage_max;

  /// No description provided for @trade_position_detail.
  ///
  /// In en, this message translates to:
  /// **'Position Detail'**
  String get trade_position_detail;

  /// No description provided for @trade_position_detail_status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get trade_position_detail_status;

  /// No description provided for @trade_position_detail_closed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get trade_position_detail_closed;

  /// No description provided for @trade_position_detail_i_know.
  ///
  /// In en, this message translates to:
  /// **'I Know'**
  String get trade_position_detail_i_know;

  /// No description provided for @trade_open_order_confirm.
  ///
  /// In en, this message translates to:
  /// **'Open Order Confirmation'**
  String get trade_open_order_confirm;

  /// No description provided for @trade_open_order_confirm_dont_show_again.
  ///
  /// In en, this message translates to:
  /// **'Don\'t show again.'**
  String get trade_open_order_confirm_dont_show_again;

  /// No description provided for @trade_close_order_confirm.
  ///
  /// In en, this message translates to:
  /// **'Close Order Confirmation'**
  String get trade_close_order_confirm;

  /// No description provided for @trade_close_order_confirm_dont_show_again.
  ///
  /// In en, this message translates to:
  /// **'Don\'t show again.'**
  String get trade_close_order_confirm_dont_show_again;

  /// No description provided for @trade_confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get trade_confirm;

  /// No description provided for @trade_close_order_confirm_failure_fetch_position.
  ///
  /// In en, this message translates to:
  /// **'Failed to fetch position'**
  String get trade_close_order_confirm_failure_fetch_position;

  /// No description provided for @trade_close_order_confirm_close_price.
  ///
  /// In en, this message translates to:
  /// **'Close Price'**
  String get trade_close_order_confirm_close_price;

  /// No description provided for @trade_close_order_confirm_pnl.
  ///
  /// In en, this message translates to:
  /// **'Est. PNL(USDT)'**
  String get trade_close_order_confirm_pnl;

  /// No description provided for @trade_close_order_confirm_failure_submit_close_order.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit close order'**
  String get trade_close_order_confirm_failure_submit_close_order;

  /// No description provided for @trade_close_order_confirm_success_submit_close_order.
  ///
  /// In en, this message translates to:
  /// **'Close order submitted successfully'**
  String get trade_close_order_confirm_success_submit_close_order;

  /// No description provided for @quick_survey_title.
  ///
  /// In en, this message translates to:
  /// **'IGNIX Quick Survey & Get Rewarded'**
  String get quick_survey_title;

  /// No description provided for @quick_survey_info.
  ///
  /// In en, this message translates to:
  /// **'Complete IGNIX’s quick survey to earn 50 USDT in trial bonus as a reward.'**
  String get quick_survey_info;

  /// No description provided for @quick_survey_join_now.
  ///
  /// In en, this message translates to:
  /// **'Join Now'**
  String get quick_survey_join_now;

  /// No description provided for @quick_survey.
  ///
  /// In en, this message translates to:
  /// **'Quick Survey'**
  String get quick_survey;

  /// No description provided for @quick_survey_questions.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get quick_survey_questions;

  /// No description provided for @quick_survey_q1.
  ///
  /// In en, this message translates to:
  /// **'Q1. How did you hear about IGNIX?'**
  String get quick_survey_q1;

  /// No description provided for @quick_survey_og_nft.
  ///
  /// In en, this message translates to:
  /// **'OG Club / NFT Community'**
  String get quick_survey_og_nft;

  /// No description provided for @quick_survey_x_kol.
  ///
  /// In en, this message translates to:
  /// **'X / KOL Sharing'**
  String get quick_survey_x_kol;

  /// No description provided for @quick_survey_search_engine.
  ///
  /// In en, this message translates to:
  /// **'Search Engine'**
  String get quick_survey_search_engine;

  /// No description provided for @quick_survey_others.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get quick_survey_others;

  /// No description provided for @quick_survey_short_answer.
  ///
  /// In en, this message translates to:
  /// **'Short Answer (optional)'**
  String get quick_survey_short_answer;

  /// No description provided for @quick_survey_q2.
  ///
  /// In en, this message translates to:
  /// **'Q2. Do you use the Web version or the App version of IGNIX more often?'**
  String get quick_survey_q2;

  /// No description provided for @quick_survey_web.
  ///
  /// In en, this message translates to:
  /// **'Web'**
  String get quick_survey_web;

  /// No description provided for @quick_survey_app.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get quick_survey_app;

  /// No description provided for @quick_survey_q3.
  ///
  /// In en, this message translates to:
  /// **'Q3. Do you have any suggestions for improvement?'**
  String get quick_survey_q3;

  /// No description provided for @quick_survey_detailed_answer.
  ///
  /// In en, this message translates to:
  /// **'Up to 200 characters can be entered.'**
  String get quick_survey_detailed_answer;

  /// No description provided for @quick_survey_submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get quick_survey_submit;

  /// No description provided for @quick_survey_congrats.
  ///
  /// In en, this message translates to:
  /// **'CONGRATS'**
  String get quick_survey_congrats;

  /// No description provided for @quick_survey_congrats_info.
  ///
  /// In en, this message translates to:
  /// **'Congrats! You\'ve completed the quick survey. 50 USDT in trial bonus has been credited to your account balance.'**
  String get quick_survey_congrats_info;

  /// No description provided for @trade_failure_position_mode_no_switch_with_cross_position_type.
  ///
  /// In en, this message translates to:
  /// **'Atomic Mode only support Isolated Margin.'**
  String get trade_failure_position_mode_no_switch_with_cross_position_type;

  /// No description provided for @trade_failure_position_type_no_switch_with_atomic_position_mode.
  ///
  /// In en, this message translates to:
  /// **'Atomic Mode only support Isolated Margin.'**
  String get trade_failure_position_type_no_switch_with_atomic_position_mode;

  /// No description provided for @trade_active_position_pnl.
  ///
  /// In en, this message translates to:
  /// **'PNL'**
  String get trade_active_position_pnl;

  /// No description provided for @trade_active_position_roi.
  ///
  /// In en, this message translates to:
  /// **'ROI%'**
  String get trade_active_position_roi;

  /// No description provided for @trade_active_position_size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get trade_active_position_size;

  /// No description provided for @trade_active_position_collateral.
  ///
  /// In en, this message translates to:
  /// **'Collateral'**
  String get trade_active_position_collateral;

  /// No description provided for @trade_active_position_position_mmr.
  ///
  /// In en, this message translates to:
  /// **'Position MMR'**
  String get trade_active_position_position_mmr;

  /// No description provided for @trade_active_position_entry_price.
  ///
  /// In en, this message translates to:
  /// **'Entry Price'**
  String get trade_active_position_entry_price;

  /// No description provided for @trade_active_position_index_price.
  ///
  /// In en, this message translates to:
  /// **'Index Price'**
  String get trade_active_position_index_price;

  /// No description provided for @trade_active_position_liq_price.
  ///
  /// In en, this message translates to:
  /// **'Liq. Price'**
  String get trade_active_position_liq_price;

  /// No description provided for @trade_active_position_adjust_collateral.
  ///
  /// In en, this message translates to:
  /// **'Adjust Collateral'**
  String get trade_active_position_adjust_collateral;

  /// No description provided for @trade_active_position_tpsl.
  ///
  /// In en, this message translates to:
  /// **'TP/SL'**
  String get trade_active_position_tpsl;

  /// No description provided for @trade_active_position_limit_close.
  ///
  /// In en, this message translates to:
  /// **'Limit Close'**
  String get trade_active_position_limit_close;

  /// No description provided for @trade_active_position_market_close.
  ///
  /// In en, this message translates to:
  /// **'Market Close'**
  String get trade_active_position_market_close;

  /// No description provided for @trade_active_position_reverse.
  ///
  /// In en, this message translates to:
  /// **'Reverse'**
  String get trade_active_position_reverse;

  /// No description provided for @trade_active_position_market_close_hint.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get trade_active_position_market_close_hint;

  /// No description provided for @trade_open_order_type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get trade_open_order_type;

  /// No description provided for @trade_open_order_direction.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get trade_open_order_direction;

  /// No description provided for @trade_open_order_size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get trade_open_order_size;

  /// No description provided for @trade_open_order_collateral.
  ///
  /// In en, this message translates to:
  /// **'Collateral'**
  String get trade_open_order_collateral;

  /// No description provided for @trade_open_order_ask_price.
  ///
  /// In en, this message translates to:
  /// **'Ask Price'**
  String get trade_open_order_ask_price;

  /// No description provided for @trade_open_order_tpsl.
  ///
  /// In en, this message translates to:
  /// **'TP/SL'**
  String get trade_open_order_tpsl;

  /// No description provided for @trade_open_order_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get trade_open_order_cancel;

  /// No description provided for @trade_open_order_adjust_price.
  ///
  /// In en, this message translates to:
  /// **'Adjust Price'**
  String get trade_open_order_adjust_price;

  /// No description provided for @trade_open_order_failure_update_tp_sl.
  ///
  /// In en, this message translates to:
  /// **'Failed to update TP/SL'**
  String get trade_open_order_failure_update_tp_sl;

  /// No description provided for @trade_open_order_success_update_tp_sl.
  ///
  /// In en, this message translates to:
  /// **'TP/SL updated successfully!'**
  String get trade_open_order_success_update_tp_sl;

  /// No description provided for @trade_pro.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get trade_pro;

  /// No description provided for @trade_matket_price.
  ///
  /// In en, this message translates to:
  /// **'Market Price'**
  String get trade_matket_price;

  /// No description provided for @trade_limit_price.
  ///
  /// In en, this message translates to:
  /// **'Limit Price'**
  String get trade_limit_price;

  /// No description provided for @trade_collateral_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount: {amount}'**
  String trade_collateral_amount(String amount);

  /// No description provided for @trade_collateral_amount_max.
  ///
  /// In en, this message translates to:
  /// **'MAX'**
  String get trade_collateral_amount_max;

  /// No description provided for @trade_settings_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'Fee Mode'**
  String get trade_settings_fee_mode;

  /// No description provided for @trade_settings_margin_mode.
  ///
  /// In en, this message translates to:
  /// **'Margin Mode'**
  String get trade_settings_margin_mode;

  /// No description provided for @trade_settings_position_mode.
  ///
  /// In en, this message translates to:
  /// **'Position Mode'**
  String get trade_settings_position_mode;

  /// No description provided for @trade_settings_collateral_type.
  ///
  /// In en, this message translates to:
  /// **'Collateral Type'**
  String get trade_settings_collateral_type;

  /// No description provided for @trade_settings_collateral_avl.
  ///
  /// In en, this message translates to:
  /// **'Avl. Collateral:'**
  String get trade_settings_collateral_avl;

  /// No description provided for @trade_settings_collateral_value.
  ///
  /// In en, this message translates to:
  /// **'Collateral Value:'**
  String get trade_settings_collateral_value;

  /// No description provided for @trade_settings_orders_confirm.
  ///
  /// In en, this message translates to:
  /// **'Orders Confirmation'**
  String get trade_settings_orders_confirm;

  /// No description provided for @trade_update_open_order_adjust_price.
  ///
  /// In en, this message translates to:
  /// **'Adjust Price'**
  String get trade_update_open_order_adjust_price;

  /// No description provided for @trade_open_order_failure_update_adjust_price.
  ///
  /// In en, this message translates to:
  /// **'Failed to update adjust price'**
  String get trade_open_order_failure_update_adjust_price;

  /// No description provided for @trade_open_order_success_update_adjust_price.
  ///
  /// In en, this message translates to:
  /// **'Adjust price updated successfully!'**
  String get trade_open_order_success_update_adjust_price;

  /// No description provided for @trade_update_open_order_adjust_price_tips.
  ///
  /// In en, this message translates to:
  /// **'Please enter the new price for the open order.'**
  String get trade_update_open_order_adjust_price_tips;

  /// No description provided for @trade_open_order_type_position_size_simple.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get trade_open_order_type_position_size_simple;

  /// No description provided for @trade_open_order_type_collateral_simple.
  ///
  /// In en, this message translates to:
  /// **'Collateral'**
  String get trade_open_order_type_collateral_simple;

  /// No description provided for @keyboard_toolbar_done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get keyboard_toolbar_done;

  /// No description provided for @trade_success_update_trade_fill.
  ///
  /// In en, this message translates to:
  /// **'PNL closed {pnl} {currency}\nFee saved {saved} USDT.'**
  String trade_success_update_trade_fill(
      String pnl, String currency, String saved);

  /// No description provided for @trade_adjust_leverage_use_auto_switch_to_max_leverage.
  ///
  /// In en, this message translates to:
  /// **'Auto-switch to Maximum Leverage'**
  String get trade_adjust_leverage_use_auto_switch_to_max_leverage;

  /// No description provided for @trade_adjust_leverage_use_auto_switch_to_max_leverage_tips.
  ///
  /// In en, this message translates to:
  /// **'When enabled, the system will automatically switch to the new maximum leverage whenever the maximum allowed leverage for the trading pair changes.'**
  String get trade_adjust_leverage_use_auto_switch_to_max_leverage_tips;

  /// No description provided for @trade_no_use_auto_switch_to_new_max_leverage_when_max_leverage_change.
  ///
  /// In en, this message translates to:
  /// **'{symbol} maximum leverage has changed from {oldMaxLeverage}x to {newMaxLeverage}x'**
  String trade_no_use_auto_switch_to_new_max_leverage_when_max_leverage_change(
      String symbol, String oldMaxLeverage, String newMaxLeverage);

  /// No description provided for @trade_use_auto_switch_to_new_max_leverage_when_max_leverage_change.
  ///
  /// In en, this message translates to:
  /// **'{symbol} maximum leverage has changed from {oldMaxLeverage}x to {newMaxLeverage}x，and the leverage has been automatically switched to {newMaxLeverage}x for you'**
  String trade_use_auto_switch_to_new_max_leverage_when_max_leverage_change(
      String symbol, String oldMaxLeverage, String newMaxLeverage);

  /// No description provided for @trade_adjust_leverage_max_leverage_change_alert.
  ///
  /// In en, this message translates to:
  /// **'Maximum Leverage Change Alert'**
  String get trade_adjust_leverage_max_leverage_change_alert;

  /// No description provided for @trade_adjust_leverage_max_leverage_change_alert_tips.
  ///
  /// In en, this message translates to:
  /// **'When enabled, the system will notify you if the maximum allowable leverage for a trading pair changes.'**
  String get trade_adjust_leverage_max_leverage_change_alert_tips;

  /// No description provided for @trade_update_position_tpsl_position_size_available.
  ///
  /// In en, this message translates to:
  /// **'Available:'**
  String get trade_update_position_tpsl_position_size_available;

  /// No description provided for @trade_update_position_tpsl_position_size_position_size_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get trade_update_position_tpsl_position_size_position_size_amount;

  /// No description provided for @trade_settings_dialog_tips_ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get trade_settings_dialog_tips_ok;

  /// No description provided for @trade_settings_fee_mode_tips_profit_share_title_1.
  ///
  /// In en, this message translates to:
  /// **'Profit Share'**
  String get trade_settings_fee_mode_tips_profit_share_title_1;

  /// No description provided for @trade_settings_fee_mode_tips_profit_share_title_2.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get trade_settings_fee_mode_tips_profit_share_title_2;

  /// No description provided for @trade_settings_fee_mode_tips_profit_share_desc.
  ///
  /// In en, this message translates to:
  /// **'Upon closing the position, a fraction of your profits (if any) is retained.'**
  String get trade_settings_fee_mode_tips_profit_share_desc;

  /// No description provided for @trade_settings_fee_mode_tips_flat_fee_title.
  ///
  /// In en, this message translates to:
  /// **'Flat Fee'**
  String get trade_settings_fee_mode_tips_flat_fee_title;

  /// No description provided for @trade_settings_fee_mode_tips_flat_fee_desc.
  ///
  /// In en, this message translates to:
  /// **'Trading Fee is charged upfront on position opening at certain fee rate, covering both opening and closing fees.'**
  String get trade_settings_fee_mode_tips_flat_fee_desc;

  /// No description provided for @trade_settings_margin_mode_cross_title.
  ///
  /// In en, this message translates to:
  /// **'Cross'**
  String get trade_settings_margin_mode_cross_title;

  /// No description provided for @trade_settings_margin_mode_cross_desc.
  ///
  /// In en, this message translates to:
  /// **'Trading Fee is charged upfront on position opening at certain fee rate, covering both opening and closing fees.'**
  String get trade_settings_margin_mode_cross_desc;

  /// No description provided for @trade_settings_margin_mode_isolated_title.
  ///
  /// In en, this message translates to:
  /// **'Isolated'**
  String get trade_settings_margin_mode_isolated_title;

  /// No description provided for @trade_settings_margin_mode_isolated_desc.
  ///
  /// In en, this message translates to:
  /// **'Each trading pair has its own Isolated Margin Account. In theevent of liquidation, risk is isolated to that trading pair.'**
  String get trade_settings_margin_mode_isolated_desc;

  /// No description provided for @trade_settings_position_mode_one_way_title.
  ///
  /// In en, this message translates to:
  /// **'One-Way'**
  String get trade_settings_position_mode_one_way_title;

  /// No description provided for @trade_settings_position_mode_one_way_desc.
  ///
  /// In en, this message translates to:
  /// **'In One-way Mode, a symbol only supports holding a position in one direction.'**
  String get trade_settings_position_mode_one_way_desc;

  /// No description provided for @trade_settings_position_mode_hedge_title.
  ///
  /// In en, this message translates to:
  /// **'Hedge'**
  String get trade_settings_position_mode_hedge_title;

  /// No description provided for @trade_settings_position_mode_hedge_desc.
  ///
  /// In en, this message translates to:
  /// **'In Hedge Mode, a symbol supports simultaneously holding long position and short position.'**
  String get trade_settings_position_mode_hedge_desc;

  /// No description provided for @trade_settings_position_mode_atomic_title.
  ///
  /// In en, this message translates to:
  /// **'Atomic'**
  String get trade_settings_position_mode_atomic_title;

  /// No description provided for @trade_settings_position_mode_atomic_desc.
  ///
  /// In en, this message translates to:
  /// **'In Atomic Mode each opening order will form an independent position.'**
  String get trade_settings_position_mode_atomic_desc;

  /// No description provided for @trade_collateral_selector_coin_name.
  ///
  /// In en, this message translates to:
  /// **'Coin Name'**
  String get trade_collateral_selector_coin_name;

  /// No description provided for @trade_collateral_selector_amount_usd_value.
  ///
  /// In en, this message translates to:
  /// **'Amount / USD Value'**
  String get trade_collateral_selector_amount_usd_value;

  /// No description provided for @trade_collateral_selector_vouchers_tip_title.
  ///
  /// In en, this message translates to:
  /// **'USDT (Vouchers)'**
  String get trade_collateral_selector_vouchers_tip_title;

  /// No description provided for @trade_collateral_selector_vouchers_tip_desc.
  ///
  /// In en, this message translates to:
  /// **'Profits are settled in USDT and can be withdrawn. Losses reduce the voucher balance but do not fully remove it until used up. Voucher itself cannot be withdrawn.'**
  String get trade_collateral_selector_vouchers_tip_desc;

  /// No description provided for @trade_collateral_selector_trial_bonus_tip_title.
  ///
  /// In en, this message translates to:
  /// **'USDT (Trial Bonus)'**
  String get trade_collateral_selector_trial_bonus_tip_title;

  /// No description provided for @trade_collateral_selector_trial_bonus_tip_desc.
  ///
  /// In en, this message translates to:
  /// **'Profits are settled in USDT and can be withdrawn. Upon position close, the used bonus is removed. Trial bonus itself cannot be withdrawn.'**
  String get trade_collateral_selector_trial_bonus_tip_desc;

  /// No description provided for @trade_collateral_selector_dialog_tips_ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get trade_collateral_selector_dialog_tips_ok;

  /// No description provided for @settings_network_line_switch_reminder.
  ///
  /// In en, this message translates to:
  /// **'Switch Reminder'**
  String get settings_network_line_switch_reminder;

  /// No description provided for @network_latency_switch_reminder.
  ///
  /// In en, this message translates to:
  /// **'Don’t Show Again'**
  String get network_latency_switch_reminder;

  /// No description provided for @trade_failure_leverage_need_enter.
  ///
  /// In en, this message translates to:
  /// **'Leverage need enter'**
  String get trade_failure_leverage_need_enter;

  /// No description provided for @trade_failure_open_long_order_take_profit_limit_with_pnl_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit value for a long position should be higher than {value}'**
  String
      trade_failure_open_long_order_take_profit_limit_with_pnl_mode_profit_share_mode(
          String value);

  /// No description provided for @trade_failure_open_short_order_take_profit_limit_with_pnl_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit value for a short position should be lower than {value}'**
  String
      trade_failure_open_short_order_take_profit_limit_with_pnl_mode_profit_share_mode(
          String value);

  /// No description provided for @trade_failure_open_long_order_stop_loss_limit_with_pnl_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss value for a long position should be lower than {value}'**
  String
      trade_failure_open_long_order_stop_loss_limit_with_pnl_mode_profit_share_mode(
          String value);

  /// No description provided for @trade_failure_open_short_order_stop_loss_limit_with_pnl_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss value for a short position should be higher than {value}'**
  String
      trade_failure_open_short_order_stop_loss_limit_with_pnl_mode_profit_share_mode(
          String value);

  /// No description provided for @trade_failure_open_long_order_take_profit_limit_with_pnl_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit value for a long position should be higher than 0.'**
  String
      get trade_failure_open_long_order_take_profit_limit_with_pnl_mode_flat_fee_mode;

  /// No description provided for @trade_failure_open_short_order_take_profit_limit_with_pnl_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit value for a short position should be lower than 0.'**
  String
      get trade_failure_open_short_order_take_profit_limit_with_pnl_mode_flat_fee_mode;

  /// No description provided for @trade_failure_open_long_order_stop_loss_limit_with_pnl_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss value for a long position should be lower than 0.'**
  String
      get trade_failure_open_long_order_stop_loss_limit_with_pnl_mode_flat_fee_mode;

  /// No description provided for @trade_failure_open_short_order_stop_loss_limit_with_pnl_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss value for a short position should be higher than 0.'**
  String
      get trade_failure_open_short_order_stop_loss_limit_with_pnl_mode_flat_fee_mode;

  /// No description provided for @trade_failure_open_long_order_take_profit_limit_with_price_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit price for a long position should be higher than the order price by 0.1%.'**
  String
      get trade_failure_open_long_order_take_profit_limit_with_price_mode_profit_share_mode;

  /// No description provided for @trade_failure_open_short_order_take_profit_limit_with_price_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit price for a short position should be lower than the order price by 0.1%.'**
  String
      get trade_failure_open_short_order_take_profit_limit_with_price_mode_profit_share_mode;

  /// No description provided for @trade_failure_open_long_order_stop_loss_limit_with_price_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss price for a long position should be lower than the order price by 0.1%.'**
  String
      get trade_failure_open_long_order_stop_loss_limit_with_price_mode_profit_share_mode;

  /// No description provided for @trade_failure_open_short_order_stop_loss_limit_with_price_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss price for a short position should be higher than the order price by 0.1%.'**
  String
      get trade_failure_open_short_order_stop_loss_limit_with_price_mode_profit_share_mode;

  /// No description provided for @trade_failure_open_long_order_take_profit_limit_with_price_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit price for a long position should be higher than the order price.'**
  String
      get trade_failure_open_long_order_take_profit_limit_with_price_mode_flat_fee_mode;

  /// No description provided for @trade_failure_open_short_order_take_profit_limit_with_price_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit price for a short position should be lower than the order price.'**
  String
      get trade_failure_open_short_order_take_profit_limit_with_price_mode_flat_fee_mode;

  /// No description provided for @trade_failure_open_long_order_stop_loss_limit_with_price_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss price for a long position should be lower than the order price.'**
  String
      get trade_failure_open_long_order_stop_loss_limit_with_price_mode_flat_fee_mode;

  /// No description provided for @trade_failure_open_short_order_stop_loss_limit_with_price_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss price for a short position should be higher than the order price.'**
  String
      get trade_failure_open_short_order_stop_loss_limit_with_price_mode_flat_fee_mode;

  /// No description provided for @trade_failure_exists_long_order_take_profit_limit_with_pnl_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit value for a long position should be higher than {value}'**
  String
      trade_failure_exists_long_order_take_profit_limit_with_pnl_mode_profit_share_mode(
          String value);

  /// No description provided for @trade_failure_exists_short_order_take_profit_limit_with_pnl_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit value for a short position should be lower than {value}'**
  String
      trade_failure_exists_short_order_take_profit_limit_with_pnl_mode_profit_share_mode(
          String value);

  /// No description provided for @trade_failure_exists_long_order_stop_loss_limit_with_pnl_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss value for a long position should be lower than {value}'**
  String
      trade_failure_exists_long_order_stop_loss_limit_with_pnl_mode_profit_share_mode(
          String value);

  /// No description provided for @trade_failure_exists_short_order_stop_loss_limit_with_pnl_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss value for a short position should be higher than {value}'**
  String
      trade_failure_exists_short_order_stop_loss_limit_with_pnl_mode_profit_share_mode(
          String value);

  /// No description provided for @trade_failure_exists_long_order_take_profit_limit_with_pnl_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit value for a long position should be higher than 0.'**
  String
      get trade_failure_exists_long_order_take_profit_limit_with_pnl_mode_flat_fee_mode;

  /// No description provided for @trade_failure_exists_short_order_take_profit_limit_with_pnl_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit value for a short position should be lower than 0.'**
  String
      get trade_failure_exists_short_order_take_profit_limit_with_pnl_mode_flat_fee_mode;

  /// No description provided for @trade_failure_exists_long_order_stop_loss_limit_with_pnl_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss value for a long position should be lower than 0.'**
  String
      get trade_failure_exists_long_order_stop_loss_limit_with_pnl_mode_flat_fee_mode;

  /// No description provided for @trade_failure_exists_short_order_stop_loss_limit_with_pnl_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss value for a short position should be higher than 0.'**
  String
      get trade_failure_exists_short_order_stop_loss_limit_with_pnl_mode_flat_fee_mode;

  /// No description provided for @trade_failure_exists_long_order_take_profit_limit_with_price_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit price for a long position should be higher than the current price by 0.1%.'**
  String
      get trade_failure_exists_long_order_take_profit_limit_with_price_mode_profit_share_mode;

  /// No description provided for @trade_failure_exists_short_order_take_profit_limit_with_price_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit price for a short position should be lower than the current price by 0.1%.'**
  String
      get trade_failure_exists_short_order_take_profit_limit_with_price_mode_profit_share_mode;

  /// No description provided for @trade_failure_exists_long_order_stop_loss_limit_with_price_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss price for a long position should be lower than the current price.'**
  String
      get trade_failure_exists_long_order_stop_loss_limit_with_price_mode_profit_share_mode;

  /// No description provided for @trade_failure_exists_short_order_stop_loss_limit_with_price_mode_profit_share_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss price for a short position should be higher than the current price.'**
  String
      get trade_failure_exists_short_order_stop_loss_limit_with_price_mode_profit_share_mode;

  /// No description provided for @trade_failure_exists_long_order_take_profit_limit_with_price_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit price for a long position should be higher than the current price.'**
  String
      get trade_failure_exists_long_order_take_profit_limit_with_price_mode_flat_fee_mode;

  /// No description provided for @trade_failure_exists_short_order_take_profit_limit_with_price_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The take-profit price for a short position should be lower than the current price.'**
  String
      get trade_failure_exists_short_order_take_profit_limit_with_price_mode_flat_fee_mode;

  /// No description provided for @trade_failure_exists_long_order_stop_loss_limit_with_price_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss price for a long position should be lower than the current price.'**
  String
      get trade_failure_exists_long_order_stop_loss_limit_with_price_mode_flat_fee_mode;

  /// No description provided for @trade_failure_exists_short_order_stop_loss_limit_with_price_mode_flat_fee_mode.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss price for a short position should be higher than the current price.'**
  String
      get trade_failure_exists_short_order_stop_loss_limit_with_price_mode_flat_fee_mode;

  /// No description provided for @trade_active_position_position_mmr_infomation_title.
  ///
  /// In en, this message translates to:
  /// **'Maintenance Margin Ratio'**
  String get trade_active_position_position_mmr_infomation_title;

  /// No description provided for @trade_active_position_position_mmr_infomation_desc.
  ///
  /// In en, this message translates to:
  /// **'The Maintenance Margin Ratio measures the risk level of a contract position. The lower the ratio, the higher the risk of the position. When the Maintenance Margin Ratio is ≤100%, forced reduction or liquidation will be triggered.'**
  String get trade_active_position_position_mmr_infomation_desc;

  /// No description provided for @trade_active_position_position_mmr_infomation_ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get trade_active_position_position_mmr_infomation_ok;

  /// No description provided for @trade_reverse_order_confirm.
  ///
  /// In en, this message translates to:
  /// **'Reverse Order Confirmation'**
  String get trade_reverse_order_confirm;

  /// No description provided for @trade_reverse_order_confirm_failure_fetch_position.
  ///
  /// In en, this message translates to:
  /// **'Failed to fetch position'**
  String get trade_reverse_order_confirm_failure_fetch_position;

  /// No description provided for @trade_reverse_order_confirm_failure_submit_reverse_order.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit reverse order'**
  String get trade_reverse_order_confirm_failure_submit_reverse_order;

  /// No description provided for @trade_reverse_order_confirm_success_submit_reverse_order.
  ///
  /// In en, this message translates to:
  /// **'Reverse order submitted successfully'**
  String get trade_reverse_order_confirm_success_submit_reverse_order;

  /// No description provided for @trade_close_reverse_confirm_price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get trade_close_reverse_confirm_price;

  /// No description provided for @trade_order_mode_liquidation.
  ///
  /// In en, this message translates to:
  /// **'Liq'**
  String get trade_order_mode_liquidation;

  /// No description provided for @trade_transaction_history_pnl_liquidation.
  ///
  /// In en, this message translates to:
  /// **'When a position is liquidated, the system will settle it. After deducting liquidation fees, the remaining margin will be transferred to the funding pool.'**
  String get trade_transaction_history_pnl_liquidation;

  /// No description provided for @trade_transaction_history_pnl_liquidation_ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get trade_transaction_history_pnl_liquidation_ok;

  /// No description provided for @modify_order_stop_loss_price_dialog_title.
  ///
  /// In en, this message translates to:
  /// **'Stop-loss Price Reminder'**
  String get modify_order_stop_loss_price_dialog_title;

  /// No description provided for @modify_long_order_stop_loss_price_dialog_desc.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss trigger price you set is lower than or equal to the estimated liquidation price ({liquidationPrice}). This may cause liquidation before the stop-loss is triggered. We recommend adjusting your stop-loss trigger price.'**
  String modify_long_order_stop_loss_price_dialog_desc(String liquidationPrice);

  /// No description provided for @modify_short_order_stop_loss_price_dialog_desc.
  ///
  /// In en, this message translates to:
  /// **'The stop-loss trigger price you set is higher than or equal to the estimated liquidation price ({liquidationPrice}). This may cause liquidation before the stop-loss is triggered. We recommend adjusting your stop-loss trigger price.'**
  String modify_short_order_stop_loss_price_dialog_desc(
      String liquidationPrice);

  /// No description provided for @modify_order_stop_loss_price_dialog_modify_order.
  ///
  /// In en, this message translates to:
  /// **'Modify Order'**
  String get modify_order_stop_loss_price_dialog_modify_order;

  /// No description provided for @modify_order_stop_loss_price_dialog_process.
  ///
  /// In en, this message translates to:
  /// **'Process'**
  String get modify_order_stop_loss_price_dialog_process;

  /// No description provided for @disable_profit_share_for_coin.
  ///
  /// In en, this message translates to:
  /// **'This Pair does not support Profit Share.\nPlease switch to Flat Fee mode'**
  String get disable_profit_share_for_coin;

  /// No description provided for @trade_trade.
  ///
  /// In en, this message translates to:
  /// **'Trade'**
  String get trade_trade;

  /// No description provided for @trade_leverage_settings.
  ///
  /// In en, this message translates to:
  /// **'Leverage Settings'**
  String get trade_leverage_settings;

  /// No description provided for @trade_order_settings.
  ///
  /// In en, this message translates to:
  /// **'Order Settings'**
  String get trade_order_settings;

  /// No description provided for @record_position_history.
  ///
  /// In en, this message translates to:
  /// **'Position History'**
  String get record_position_history;

  /// No description provided for @trade_position_history_status.
  ///
  /// In en, this message translates to:
  /// **'Status: '**
  String get trade_position_history_status;

  /// No description provided for @trade_position_history_type_open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get trade_position_history_type_open;

  /// No description provided for @trade_position_history_type_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get trade_position_history_type_close;

  /// No description provided for @trade_position_history_type_liquidation.
  ///
  /// In en, this message translates to:
  /// **'Liquidated'**
  String get trade_position_history_type_liquidation;

  /// No description provided for @position_history_realized_pnl.
  ///
  /// In en, this message translates to:
  /// **'Realized PNL'**
  String get position_history_realized_pnl;

  /// No description provided for @position_history_avg_enter_price.
  ///
  /// In en, this message translates to:
  /// **'Avg. Entry Price'**
  String get position_history_avg_enter_price;

  /// No description provided for @position_history_max_open_interest.
  ///
  /// In en, this message translates to:
  /// **'Max Open Interest'**
  String get position_history_max_open_interest;

  /// No description provided for @position_history_realized_roi.
  ///
  /// In en, this message translates to:
  /// **'Realized ROI%'**
  String get position_history_realized_roi;

  /// No description provided for @position_history_avg_close_price.
  ///
  /// In en, this message translates to:
  /// **'Avg. Close Price'**
  String get position_history_avg_close_price;

  /// No description provided for @position_history_close_volume.
  ///
  /// In en, this message translates to:
  /// **'Close Volume'**
  String get position_history_close_volume;

  /// No description provided for @position_history_open_time.
  ///
  /// In en, this message translates to:
  /// **'Open Time:'**
  String get position_history_open_time;

  /// No description provided for @position_history_close_time.
  ///
  /// In en, this message translates to:
  /// **'Close Time:'**
  String get position_history_close_time;

  /// No description provided for @trade_position_share_username.
  ///
  /// In en, this message translates to:
  /// **'User Name'**
  String get trade_position_share_username;

  /// No description provided for @trade_position_share_collateral_type.
  ///
  /// In en, this message translates to:
  /// **'Collateral Type'**
  String get trade_position_share_collateral_type;

  /// No description provided for @trade_position_share_roe.
  ///
  /// In en, this message translates to:
  /// **'ROI%'**
  String get trade_position_share_roe;

  /// No description provided for @trade_share_position_trade_with_0_fees_on_surf_1.
  ///
  /// In en, this message translates to:
  /// **'Trade with '**
  String get trade_share_position_trade_with_0_fees_on_surf_1;

  /// No description provided for @trade_share_position_trade_with_0_fees_on_surf_2.
  ///
  /// In en, this message translates to:
  /// **'0 fees'**
  String get trade_share_position_trade_with_0_fees_on_surf_2;

  /// No description provided for @trade_share_position_trade_with_0_fees_on_surf_3.
  ///
  /// In en, this message translates to:
  /// **' on IGNIX!'**
  String get trade_share_position_trade_with_0_fees_on_surf_3;

  /// No description provided for @trade_position_history_realized_pnl_popup_title.
  ///
  /// In en, this message translates to:
  /// **'Realized PNL Details'**
  String get trade_position_history_realized_pnl_popup_title;

  /// No description provided for @trade_select_collateral.
  ///
  /// In en, this message translates to:
  /// **'Select Collateral'**
  String get trade_select_collateral;

  /// No description provided for @trade_adjust_leverage_tips.
  ///
  /// In en, this message translates to:
  /// **'High leverage carries a high risk of liquidation. Please manage your trading risk carefully.'**
  String get trade_adjust_leverage_tips;

  /// No description provided for @trade_empty_active_position.
  ///
  /// In en, this message translates to:
  /// **'No Open Positions'**
  String get trade_empty_active_position;

  /// No description provided for @trade_empty_open_order.
  ///
  /// In en, this message translates to:
  /// **'No Open Orders'**
  String get trade_empty_open_order;

  /// No description provided for @trade_kline_candlestick_style_settings.
  ///
  /// In en, this message translates to:
  /// **'Candlestick Style Settings'**
  String get trade_kline_candlestick_style_settings;

  /// No description provided for @trade_kline_candlestick_style_classic.
  ///
  /// In en, this message translates to:
  /// **'Classic Color'**
  String get trade_kline_candlestick_style_classic;

  /// No description provided for @trade_kline_candlestick_style_surf.
  ///
  /// In en, this message translates to:
  /// **'IGNIX Theme Color'**
  String get trade_kline_candlestick_style_surf;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
