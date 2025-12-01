import 'package:ignix/core/wrapper/surf_talker_wrapper.dart';
import 'package:ignix/domain/transfer/req/transfer_action_type.dart';
import 'package:ignix/ui/campaign/campaign_screen.dart';
import 'package:ignix/ui/debug/proxy_talker_button.dart';
import 'package:ignix/ui/debug/widget_test_screen.dart';
import 'package:ignix/ui/discover/discover_screen.dart';
import 'package:ignix/ui/discover_search/discover_search_screen.dart';
import 'package:ignix/ui/leaderboard/leaderboard_screen.dart';
import 'package:ignix/ui/link_desktop_wallet/link_desktop_wallet_screen.dart';
import 'package:ignix/ui/login/login_screen.dart';
import 'package:ignix/ui/login_with_enter_email/login_with_enter_email_screen.dart';
import 'package:ignix/ui/login_with_verify_email_code/login_with_verify_email_code_screen.dart';
import 'package:ignix/ui/main/main_screen.dart';
import 'package:ignix/ui/profile/profile_screen.dart';
import 'package:ignix/ui/profile_deposit/profile_deposit_screen.dart';
import 'package:ignix/ui/profile_history/profile_history_screen.dart';
import 'package:ignix/ui/profile_search/profile_search_screen.dart';
import 'package:ignix/ui/profile_withdraw/profile_withdraw_screen.dart';
import 'package:ignix/ui/profile_withdraw_internal/profile_withdraw_internal_screen.dart';
import 'package:ignix/ui/profile_withdraw_qr/profile_withdraw_qr_screen.dart';
import 'package:ignix/ui/quick_survey/quick_survey_screen.dart';
import 'package:ignix/ui/record/record_screen.dart';
import 'package:ignix/ui/referrals/referrals_screen.dart';
import 'package:ignix/ui/settings/settings_screen.dart';
import 'package:ignix/ui/settings_about_us/settings_about_us_screen.dart';
import 'package:ignix/ui/settings_network_line/settings_network_line_screen.dart';
import 'package:ignix/ui/settings_notification/settings_notification_screen.dart';
import 'package:ignix/ui/settings_preference/settings_preference_screen.dart';
import 'package:ignix/ui/settings_preference_appearance/settings_preference_appearance_screen.dart';
import 'package:ignix/ui/settings_preference_color_preference/settings_preference_color_preference_screen.dart';
import 'package:ignix/ui/settings_preference_language/settings_preference_language_screen.dart';
import 'package:ignix/ui/settings_security/settings_security_screen.dart';
import 'package:ignix/ui/settings_security_account_related/settings_security_account_related_screen.dart';
import 'package:ignix/ui/settings_security_account_related_detail/settings_security_account_related_detail_screen.dart';
import 'package:ignix/ui/settings_support/settings_support_screen.dart';
import 'package:ignix/ui/stats/stats_screen.dart';
import 'package:ignix/ui/trade/trade_screen.dart';
import 'package:ignix/ui/webview/webview_screen.dart';
import 'package:ignix/ui/welcome/welcome_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talker_flutter/talker_flutter.dart';

part 'app_routes.g.dart';

class AppRoutes {
  static const String talker = "/talker";
  static const String proxyTalker = "/proxy_talker";
  static const String widgetTest = "/widget_test";

  static const String welcome = "/welcome";

  static const String login = "/login";
  static const String loginWithEnterEmail = "/login_with_enter_email";
  static const String loginWithVerifyEmailCode = "/login_with_verify_email_code";
  static const String linkDesktopWallet = "/login/link_desktop_wallet";

  static const String main = "/main";
  static const String discover = "/main/pool";
  static const String trade = "/main/trade";
  static const String stats = "/main/stats";
  static const String profile = "/main/profile";
  static const String discoverSearch = "/main/pool/search";

  static const String leaderboard = "/leaderboard";
  static const String referrals = "/referrals";

  static const String profileDetail = "/profile/detail";
  static const String profileHistory = "/profile/history";
  static const String profileSearch = "/profile/search";
  static const String profileDeposit = "/profile/deposit";
  static const String profileWithdraw = "/profile/withdraw";
  static const String profileWithdrawInternal = "/profile/withdraw/internal";
  static const String profileWithdrawQr = "/profile/withdraw/ar";

  static const String settings = "/settings";
  static const String settingsNetworkLine = "/settings/network/line";
  static const String settingsAboutUs = "/settings/about/us";
  static const String settingsSupport = "/settings/support";
  static const String settingsNotification = "/settings/notification";
  static const String settingsPreference = "/settings/preference";
  static const String settingsPreferenceLanguage = "/settings/preference/language";
  static const String settingsPreferenceAppearance = "/settings/preference/appearance";
  static const String settingsPreferenceColorPreference = "/settings/preference/color/preference";
  static const String settingsSecurity = "/settings/security";
  static const String settingsSecurityAccountRelated = "/settings/security/account/related";
  static const String settingsSecurityAccountRelatedDetail = "/settings/security/account/related/detail";

  static const String record = "/record";
  static const String webview = "/webview";
  static const String campaign = "/campaign";
  static const String quickSurvey = "/quick/survey";
}

@TypedGoRoute<TalkerScreenRoute>(path: AppRoutes.talker)
class TalkerScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return TalkerScreen(talker: SurfTalkerWrapper.talker);
  }
}

@TypedGoRoute<WelcomeScreenRoute>(path: AppRoutes.welcome)
class WelcomeScreenRoute extends GoRouteData {
  final LoginLocation loginLocation;

  WelcomeScreenRoute({this.loginLocation = LoginLocation.inWelcome});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return WelcomeScreen(loginLocation: loginLocation);
  }
}

@TypedGoRoute<LoginScreenRoute>(path: AppRoutes.login)
class LoginScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const LoginScreen();
  }
}

@TypedGoRoute<LoginWithEnterEmailScreenRoute>(path: AppRoutes.loginWithEnterEmail)
class LoginWithEnterEmailScreenRoute extends GoRouteData {
  final LoginLocation loginLocation;

  LoginWithEnterEmailScreenRoute({required this.loginLocation});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return LoginWithEnterEmailScreen(loginLocation: loginLocation);
  }
}

@TypedGoRoute<LoginWithVerifyEmailCodeRoute>(path: AppRoutes.loginWithVerifyEmailCode)
class LoginWithVerifyEmailCodeRoute extends GoRouteData {
  final String email;
  final LoginLocation loginLocation;

  LoginWithVerifyEmailCodeRoute({required this.email, required this.loginLocation});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return LoginWithVerifyEmailCodeScreen(email: email, loginLocation: loginLocation);
  }
}

@TypedGoRoute<LinkDesktopWalletScreenRoute>(path: AppRoutes.linkDesktopWallet)
class LinkDesktopWalletScreenRoute extends GoRouteData {
  final LoginLocation loginLocation;

  LinkDesktopWalletScreenRoute({required this.loginLocation});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return LinkDesktopWalletScreen(loginLocation: loginLocation);
  }
}

@TypedStatefulShellRoute<MainScreenShellRoute>(
  branches: [
    TypedStatefulShellBranch<DiscoverScreenBranchData>(
        routes: [TypedGoRoute<DiscoverScreenRoute>(path: AppRoutes.discover)]),
    TypedStatefulShellBranch<TradeScreenBranchData>(routes: [TypedGoRoute<TradeScreenRoute>(path: AppRoutes.trade)]),
    TypedStatefulShellBranch<ProfileScreenBranchData>(
        routes: [TypedGoRoute<ProfileScreenRoute>(path: AppRoutes.profile)]),
    TypedStatefulShellBranch<StatsScreenBranchData>(routes: [TypedGoRoute<StatsScreenRoute>(path: AppRoutes.stats)]),
    TypedStatefulShellBranch<LeaderboardScreenBranchData>(
        routes: [TypedGoRoute<LeaderboardScreenRoute>(path: AppRoutes.leaderboard)]),
    TypedStatefulShellBranch<ReferralsScreenBranchData>(
        routes: [TypedGoRoute<ReferralsScreenRoute>(path: AppRoutes.referrals)]),
  ],
)
class MainScreenShellRoute extends StatefulShellRouteData {
  const MainScreenShellRoute();

  static const String $initialLocation = AppRoutes.discover;

  @override
  Page<void> pageBuilder(BuildContext context, GoRouterState state, StatefulNavigationShell navigationShell) {
    if (state.matchedLocation == AppRoutes.welcome) {
      return NoTransitionPage(key: state.pageKey, child: MainScreen(navigationShell: navigationShell));
    }

    return MaterialPage<void>(key: state.pageKey, child: MainScreen(navigationShell: navigationShell));
  }
}

/// main.go() -> auto redirect to 'pool'
@TypedGoRoute<MainScreenRoute>(path: AppRoutes.main)
class MainScreenRoute extends GoRouteData {
  const MainScreenRoute();
}

class DiscoverScreenBranchData extends StatefulShellBranchData {
  const DiscoverScreenBranchData();
}

class DiscoverScreenRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage<void>(key: state.pageKey, child: const DiscoverScreen());
  }
}

@TypedGoRoute<DiscoverSearchScreenRoute>(path: AppRoutes.discoverSearch)
class DiscoverSearchScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const DiscoverSearchScreen();
  }
}

class TradeScreenBranchData extends StatefulShellBranchData {
  const TradeScreenBranchData();
}

class TradeScreenRoute extends GoRouteData {
  final String? pairId;

  TradeScreenRoute({this.pairId});

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage<void>(key: state.pageKey, child: TradeScreen(pairId: pairId));
  }
}

class StatsScreenBranchData extends StatefulShellBranchData {
  const StatsScreenBranchData();
}

class StatsScreenRoute extends GoRouteData {
  final bool isOpenMyPairsData;
  final bool isTradingCompetition;

  StatsScreenRoute({this.isOpenMyPairsData = false, this.isTradingCompetition = false});

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage<void>(
        key: state.pageKey,
        child: StatsScreen(
          isOpenMyPairsData: isOpenMyPairsData,
        ));
  }
}

class ProfileScreenBranchData extends StatefulShellBranchData {
  const ProfileScreenBranchData();
}

class ProfileScreenRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage<void>(key: state.pageKey, child: const ProfileScreen());
  }
}

@TypedGoRoute<ProfileHistoryScreenRoute>(path: AppRoutes.profileHistory)
class ProfileHistoryScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const ProfileHistoryScreen();
  }
}

@TypedGoRoute<ProfileSearchScreenRoute>(path: AppRoutes.profileSearch)
class ProfileSearchScreenRoute extends GoRouteData {
  final TransferActionType type;

  ProfileSearchScreenRoute({required this.type});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ProfileSearchScreen(type: type);
  }
}

@TypedGoRoute<ProfileDepositScreenRoute>(path: AppRoutes.profileDeposit)
class ProfileDepositScreenRoute extends GoRouteData {
  final String coinCode;

  ProfileDepositScreenRoute({required this.coinCode});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ProfileDepositScreen(coinCode: coinCode);
  }
}

@TypedGoRoute<ProfileWithdrawScreenRoute>(path: AppRoutes.profileWithdraw)
class ProfileWithdrawScreenRoute extends GoRouteData {
  final String coinCode;

  ProfileWithdrawScreenRoute({required this.coinCode});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ProfileWithdrawScreen(coinCode: coinCode);
  }
}

@TypedGoRoute<ProfileWithdrawInternalScreenRoute>(path: AppRoutes.profileWithdrawInternal)
class ProfileWithdrawInternalScreenRoute extends GoRouteData {
  final String coinCode;

  ProfileWithdrawInternalScreenRoute({required this.coinCode});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ProfileWithdrawInternalScreen(coinCode: coinCode);
  }
}

@TypedGoRoute<ProfileWithdrawQrScreenRoute>(path: AppRoutes.profileWithdrawQr)
class ProfileWithdrawQrScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const ProfileWithdrawQrScreen();
  }
}

@TypedGoRoute<SettingsScreenRoute>(path: AppRoutes.settings)
class SettingsScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SettingsScreen();
  }
}


class ReferralsScreenBranchData extends StatefulShellBranchData {
  const ReferralsScreenBranchData();
}

@TypedGoRoute<ReferralsScreenRoute>(path: AppRoutes.referrals)
class ReferralsScreenRoute extends GoRouteData {

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage<void>(
      key: state.pageKey,
      child: const ReferralsScreen(),
    );
  }
}

@TypedGoRoute<SettingsSecurityScreenRoute>(path: AppRoutes.settingsSecurity)
class SettingsSecurityScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SettingsSecurityScreen();
  }
}

@TypedGoRoute<SettingsSecurityAccountRelatedScreenRoute>(path: AppRoutes.settingsSecurityAccountRelated)
class SettingsSecurityAccountRelatedScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SettingsSecurityAccountRelatedScreen();
  }
}

@TypedGoRoute<SettingsSecurityAccountRelatedDetailScreenRoute>(path: AppRoutes.settingsSecurityAccountRelatedDetail)
class SettingsSecurityAccountRelatedDetailScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SettingsSecurityAccountRelatedDetailScreen();
  }
}

@TypedGoRoute<SettingsPreferenceScreenRoute>(path: AppRoutes.settingsPreference)
class SettingsPreferenceScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SettingsPreferenceScreen();
  }
}

@TypedGoRoute<SettingsPreferenceLanguageScreenRoute>(path: AppRoutes.settingsPreferenceLanguage)
class SettingsPreferenceLanguageScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SettingsPreferenceLanguageScreen();
  }
}

@TypedGoRoute<SettingsPreferenceAppearanceScreenRoute>(path: AppRoutes.settingsPreferenceAppearance)
class SettingsPreferenceAppearanceScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SettingsPreferenceAppearanceScreen();
  }
}

@TypedGoRoute<SettingsPreferenceColorPreferenceScreenRoute>(path: AppRoutes.settingsPreferenceColorPreference)
class SettingsPreferenceColorPreferenceScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SettingsPreferenceColorPreferenceScreen();
  }
}

@TypedGoRoute<SettingsNetworkLineScreenRoute>(path: AppRoutes.settingsNetworkLine)
class SettingsNetworkLineScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SettingsNetworkLineScreen();
  }
}

@TypedGoRoute<SettingsNotificationScreenRoute>(path: AppRoutes.settingsNotification)
class SettingsNotificationScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SettingsNotificationScreen();
  }
}

@TypedGoRoute<SettingsSupportScreenRoute>(path: AppRoutes.settingsSupport)
class SettingsSupportScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SettingsSupportScreen();
  }
}

@TypedGoRoute<SettingsAboutUsScreenRoute>(path: AppRoutes.settingsAboutUs)
class SettingsAboutUsScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SettingsAboutUsScreen();
  }
}

@TypedGoRoute<RecordScreenRoute>(path: AppRoutes.record)
class RecordScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const RecordScreen();
  }
}

@TypedGoRoute<WebviewScreenRoute>(path: AppRoutes.webview)
class WebviewScreenRoute extends GoRouteData {
  Uri uri;

  WebviewScreenRoute({required this.uri});

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return WebviewScreen(uri: uri);
  }
}

@TypedGoRoute<CampaignScreenRoute>(path: AppRoutes.campaign)
class CampaignScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const CampaignScreen();
  }
}

@TypedGoRoute<WidgetTestScreenRoute>(path: AppRoutes.widgetTest)
class WidgetTestScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const WidgetTestScreen();
  }
}

@TypedGoRoute<QuickSurveyScreenRoute>(path: AppRoutes.quickSurvey)
class QuickSurveyScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const QuickSurveyScreen();
  }
}

class LeaderboardScreenBranchData extends StatefulShellBranchData {
  const LeaderboardScreenBranchData();
}

@TypedGoRoute<LeaderboardScreenRoute>(path: AppRoutes.leaderboard)
class LeaderboardScreenRoute extends GoRouteData {
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const LeaderboardScreen();
  }

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage<void>(
      key: state.pageKey,
      child: const LeaderboardScreen(),
    );
  }
}
