// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
      $talkerScreenRoute,
      $welcomeScreenRoute,
      $loginScreenRoute,
      $loginWithEnterEmailScreenRoute,
      $loginWithVerifyEmailCodeRoute,
      $linkDesktopWalletScreenRoute,
      $mainScreenShellRoute,
      $mainScreenRoute,
      $discoverSearchScreenRoute,
      $profileHistoryScreenRoute,
      $profileSearchScreenRoute,
      $profileDepositScreenRoute,
      $profileWithdrawScreenRoute,
      $profileWithdrawInternalScreenRoute,
      $profileWithdrawQrScreenRoute,
      $settingsScreenRoute,
      $referralsScreenRoute,
      $settingsSecurityScreenRoute,
      $settingsSecurityAccountRelatedScreenRoute,
      $settingsSecurityAccountRelatedDetailScreenRoute,
      $settingsPreferenceScreenRoute,
      $settingsPreferenceLanguageScreenRoute,
      $settingsPreferenceAppearanceScreenRoute,
      $settingsPreferenceColorPreferenceScreenRoute,
      $settingsNetworkLineScreenRoute,
      $settingsNotificationScreenRoute,
      $settingsSupportScreenRoute,
      $settingsAboutUsScreenRoute,
      $recordScreenRoute,
      $webviewScreenRoute,
      $campaignScreenRoute,
      $widgetTestScreenRoute,
      $quickSurveyScreenRoute,
      $leaderboardScreenRoute,
    ];

RouteBase get $talkerScreenRoute => GoRouteData.$route(
      path: '/talker',
      factory: $TalkerScreenRouteExtension._fromState,
    );

extension $TalkerScreenRouteExtension on TalkerScreenRoute {
  static TalkerScreenRoute _fromState(GoRouterState state) =>
      TalkerScreenRoute();

  String get location => GoRouteData.$location(
        '/talker',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $welcomeScreenRoute => GoRouteData.$route(
      path: '/welcome',
      factory: $WelcomeScreenRouteExtension._fromState,
    );

extension $WelcomeScreenRouteExtension on WelcomeScreenRoute {
  static WelcomeScreenRoute _fromState(GoRouterState state) =>
      WelcomeScreenRoute(
        loginLocation: _$convertMapValue('login-location',
                state.uri.queryParameters, _$LoginLocationEnumMap._$fromName) ??
            LoginLocation.inWelcome,
      );

  String get location => GoRouteData.$location(
        '/welcome',
        queryParams: {
          if (loginLocation != LoginLocation.inWelcome)
            'login-location': _$LoginLocationEnumMap[loginLocation],
        },
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

const _$LoginLocationEnumMap = {
  LoginLocation.inWelcome: 'in-welcome',
  LoginLocation.inOther: 'in-other',
};

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}

extension<T extends Enum> on Map<T, String> {
  T? _$fromName(String? value) =>
      entries.where((element) => element.value == value).firstOrNull?.key;
}

RouteBase get $loginScreenRoute => GoRouteData.$route(
      path: '/login',
      factory: $LoginScreenRouteExtension._fromState,
    );

extension $LoginScreenRouteExtension on LoginScreenRoute {
  static LoginScreenRoute _fromState(GoRouterState state) => LoginScreenRoute();

  String get location => GoRouteData.$location(
        '/login',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $loginWithEnterEmailScreenRoute => GoRouteData.$route(
      path: '/login_with_enter_email',
      factory: $LoginWithEnterEmailScreenRouteExtension._fromState,
    );

extension $LoginWithEnterEmailScreenRouteExtension
    on LoginWithEnterEmailScreenRoute {
  static LoginWithEnterEmailScreenRoute _fromState(GoRouterState state) =>
      LoginWithEnterEmailScreenRoute(
        loginLocation: _$LoginLocationEnumMap
            ._$fromName(state.uri.queryParameters['login-location']!)!,
      );

  String get location => GoRouteData.$location(
        '/login_with_enter_email',
        queryParams: {
          'login-location': _$LoginLocationEnumMap[loginLocation],
        },
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $loginWithVerifyEmailCodeRoute => GoRouteData.$route(
      path: '/login_with_verify_email_code',
      factory: $LoginWithVerifyEmailCodeRouteExtension._fromState,
    );

extension $LoginWithVerifyEmailCodeRouteExtension
    on LoginWithVerifyEmailCodeRoute {
  static LoginWithVerifyEmailCodeRoute _fromState(GoRouterState state) =>
      LoginWithVerifyEmailCodeRoute(
        email: state.uri.queryParameters['email']!,
        loginLocation: _$LoginLocationEnumMap
            ._$fromName(state.uri.queryParameters['login-location']!)!,
      );

  String get location => GoRouteData.$location(
        '/login_with_verify_email_code',
        queryParams: {
          'email': email,
          'login-location': _$LoginLocationEnumMap[loginLocation],
        },
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $linkDesktopWalletScreenRoute => GoRouteData.$route(
      path: '/login/link_desktop_wallet',
      factory: $LinkDesktopWalletScreenRouteExtension._fromState,
    );

extension $LinkDesktopWalletScreenRouteExtension
    on LinkDesktopWalletScreenRoute {
  static LinkDesktopWalletScreenRoute _fromState(GoRouterState state) =>
      LinkDesktopWalletScreenRoute(
        loginLocation: _$LoginLocationEnumMap
            ._$fromName(state.uri.queryParameters['login-location']!)!,
      );

  String get location => GoRouteData.$location(
        '/login/link_desktop_wallet',
        queryParams: {
          'login-location': _$LoginLocationEnumMap[loginLocation],
        },
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $mainScreenShellRoute => StatefulShellRouteData.$route(
      factory: $MainScreenShellRouteExtension._fromState,
      branches: [
        StatefulShellBranchData.$branch(
          routes: [
            GoRouteData.$route(
              path: '/main/pool',
              factory: $DiscoverScreenRouteExtension._fromState,
            ),
          ],
        ),
        StatefulShellBranchData.$branch(
          routes: [
            GoRouteData.$route(
              path: '/main/trade',
              factory: $TradeScreenRouteExtension._fromState,
            ),
          ],
        ),
        StatefulShellBranchData.$branch(
          routes: [
            GoRouteData.$route(
              path: '/main/profile',
              factory: $ProfileScreenRouteExtension._fromState,
            ),
          ],
        ),
        StatefulShellBranchData.$branch(
          routes: [
            GoRouteData.$route(
              path: '/main/stats',
              factory: $StatsScreenRouteExtension._fromState,
            ),
          ],
        ),
        StatefulShellBranchData.$branch(
          routes: [
            GoRouteData.$route(
              path: '/leaderboard',
              factory: $LeaderboardScreenRouteExtension._fromState,
            ),
          ],
        ),
        StatefulShellBranchData.$branch(
          routes: [
            GoRouteData.$route(
              path: '/referrals',
              factory: $ReferralsScreenRouteExtension._fromState,
            ),
          ],
        ),
      ],
    );

extension $MainScreenShellRouteExtension on MainScreenShellRoute {
  static MainScreenShellRoute _fromState(GoRouterState state) =>
      const MainScreenShellRoute();
}

extension $DiscoverScreenRouteExtension on DiscoverScreenRoute {
  static DiscoverScreenRoute _fromState(GoRouterState state) =>
      DiscoverScreenRoute();

  String get location => GoRouteData.$location(
        '/main/pool',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TradeScreenRouteExtension on TradeScreenRoute {
  static TradeScreenRoute _fromState(GoRouterState state) => TradeScreenRoute(
        pairId: state.uri.queryParameters['pair-id'],
      );

  String get location => GoRouteData.$location(
        '/main/trade',
        queryParams: {
          if (pairId != null) 'pair-id': pairId,
        },
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $ProfileScreenRouteExtension on ProfileScreenRoute {
  static ProfileScreenRoute _fromState(GoRouterState state) =>
      ProfileScreenRoute();

  String get location => GoRouteData.$location(
        '/main/profile',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $StatsScreenRouteExtension on StatsScreenRoute {
  static StatsScreenRoute _fromState(GoRouterState state) => StatsScreenRoute(
        isOpenMyPairsData: _$convertMapValue('is-open-my-pairs-data',
                state.uri.queryParameters, _$boolConverter) ??
            false,
        isTradingCompetition: _$convertMapValue('is-trading-competition',
                state.uri.queryParameters, _$boolConverter) ??
            false,
      );

  String get location => GoRouteData.$location(
        '/main/stats',
        queryParams: {
          if (isOpenMyPairsData != false)
            'is-open-my-pairs-data': isOpenMyPairsData.toString(),
          if (isTradingCompetition != false)
            'is-trading-competition': isTradingCompetition.toString(),
        },
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $LeaderboardScreenRouteExtension on LeaderboardScreenRoute {
  static LeaderboardScreenRoute _fromState(GoRouterState state) =>
      LeaderboardScreenRoute();

  String get location => GoRouteData.$location(
        '/leaderboard',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $ReferralsScreenRouteExtension on ReferralsScreenRoute {
  static ReferralsScreenRoute _fromState(GoRouterState state) =>
      ReferralsScreenRoute();

  String get location => GoRouteData.$location(
        '/referrals',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

bool _$boolConverter(String value) {
  switch (value) {
    case 'true':
      return true;
    case 'false':
      return false;
    default:
      throw UnsupportedError('Cannot convert "$value" into a bool.');
  }
}

RouteBase get $mainScreenRoute => GoRouteData.$route(
      path: '/main',
      factory: $MainScreenRouteExtension._fromState,
    );

extension $MainScreenRouteExtension on MainScreenRoute {
  static MainScreenRoute _fromState(GoRouterState state) =>
      const MainScreenRoute();

  String get location => GoRouteData.$location(
        '/main',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $discoverSearchScreenRoute => GoRouteData.$route(
      path: '/main/pool/search',
      factory: $DiscoverSearchScreenRouteExtension._fromState,
    );

extension $DiscoverSearchScreenRouteExtension on DiscoverSearchScreenRoute {
  static DiscoverSearchScreenRoute _fromState(GoRouterState state) =>
      DiscoverSearchScreenRoute();

  String get location => GoRouteData.$location(
        '/main/pool/search',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $profileHistoryScreenRoute => GoRouteData.$route(
      path: '/profile/history',
      factory: $ProfileHistoryScreenRouteExtension._fromState,
    );

extension $ProfileHistoryScreenRouteExtension on ProfileHistoryScreenRoute {
  static ProfileHistoryScreenRoute _fromState(GoRouterState state) =>
      ProfileHistoryScreenRoute();

  String get location => GoRouteData.$location(
        '/profile/history',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $profileSearchScreenRoute => GoRouteData.$route(
      path: '/profile/search',
      factory: $ProfileSearchScreenRouteExtension._fromState,
    );

extension $ProfileSearchScreenRouteExtension on ProfileSearchScreenRoute {
  static ProfileSearchScreenRoute _fromState(GoRouterState state) =>
      ProfileSearchScreenRoute(
        type: _$TransferActionTypeEnumMap
            ._$fromName(state.uri.queryParameters['type']!)!,
      );

  String get location => GoRouteData.$location(
        '/profile/search',
        queryParams: {
          'type': _$TransferActionTypeEnumMap[type],
        },
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

const _$TransferActionTypeEnumMap = {
  TransferActionType.deposit: 'deposit',
  TransferActionType.withdraw: 'withdraw',
  TransferActionType.internalWithdraw: 'internal-withdraw',
};

RouteBase get $profileDepositScreenRoute => GoRouteData.$route(
      path: '/profile/deposit',
      factory: $ProfileDepositScreenRouteExtension._fromState,
    );

extension $ProfileDepositScreenRouteExtension on ProfileDepositScreenRoute {
  static ProfileDepositScreenRoute _fromState(GoRouterState state) =>
      ProfileDepositScreenRoute(
        coinCode: state.uri.queryParameters['coin-code']!,
      );

  String get location => GoRouteData.$location(
        '/profile/deposit',
        queryParams: {
          'coin-code': coinCode,
        },
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $profileWithdrawScreenRoute => GoRouteData.$route(
      path: '/profile/withdraw',
      factory: $ProfileWithdrawScreenRouteExtension._fromState,
    );

extension $ProfileWithdrawScreenRouteExtension on ProfileWithdrawScreenRoute {
  static ProfileWithdrawScreenRoute _fromState(GoRouterState state) =>
      ProfileWithdrawScreenRoute(
        coinCode: state.uri.queryParameters['coin-code']!,
      );

  String get location => GoRouteData.$location(
        '/profile/withdraw',
        queryParams: {
          'coin-code': coinCode,
        },
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $profileWithdrawInternalScreenRoute => GoRouteData.$route(
      path: '/profile/withdraw/internal',
      factory: $ProfileWithdrawInternalScreenRouteExtension._fromState,
    );

extension $ProfileWithdrawInternalScreenRouteExtension
    on ProfileWithdrawInternalScreenRoute {
  static ProfileWithdrawInternalScreenRoute _fromState(GoRouterState state) =>
      ProfileWithdrawInternalScreenRoute(
        coinCode: state.uri.queryParameters['coin-code']!,
      );

  String get location => GoRouteData.$location(
        '/profile/withdraw/internal',
        queryParams: {
          'coin-code': coinCode,
        },
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $profileWithdrawQrScreenRoute => GoRouteData.$route(
      path: '/profile/withdraw/ar',
      factory: $ProfileWithdrawQrScreenRouteExtension._fromState,
    );

extension $ProfileWithdrawQrScreenRouteExtension
    on ProfileWithdrawQrScreenRoute {
  static ProfileWithdrawQrScreenRoute _fromState(GoRouterState state) =>
      ProfileWithdrawQrScreenRoute();

  String get location => GoRouteData.$location(
        '/profile/withdraw/ar',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsScreenRoute => GoRouteData.$route(
      path: '/settings',
      factory: $SettingsScreenRouteExtension._fromState,
    );

extension $SettingsScreenRouteExtension on SettingsScreenRoute {
  static SettingsScreenRoute _fromState(GoRouterState state) =>
      SettingsScreenRoute();

  String get location => GoRouteData.$location(
        '/settings',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $referralsScreenRoute => GoRouteData.$route(
      path: '/referrals',
      factory: $ReferralsScreenRouteExtension._fromState,
    );

RouteBase get $settingsSecurityScreenRoute => GoRouteData.$route(
      path: '/settings/security',
      factory: $SettingsSecurityScreenRouteExtension._fromState,
    );

extension $SettingsSecurityScreenRouteExtension on SettingsSecurityScreenRoute {
  static SettingsSecurityScreenRoute _fromState(GoRouterState state) =>
      SettingsSecurityScreenRoute();

  String get location => GoRouteData.$location(
        '/settings/security',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsSecurityAccountRelatedScreenRoute => GoRouteData.$route(
      path: '/settings/security/account/related',
      factory: $SettingsSecurityAccountRelatedScreenRouteExtension._fromState,
    );

extension $SettingsSecurityAccountRelatedScreenRouteExtension
    on SettingsSecurityAccountRelatedScreenRoute {
  static SettingsSecurityAccountRelatedScreenRoute _fromState(
          GoRouterState state) =>
      SettingsSecurityAccountRelatedScreenRoute();

  String get location => GoRouteData.$location(
        '/settings/security/account/related',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsSecurityAccountRelatedDetailScreenRoute =>
    GoRouteData.$route(
      path: '/settings/security/account/related/detail',
      factory:
          $SettingsSecurityAccountRelatedDetailScreenRouteExtension._fromState,
    );

extension $SettingsSecurityAccountRelatedDetailScreenRouteExtension
    on SettingsSecurityAccountRelatedDetailScreenRoute {
  static SettingsSecurityAccountRelatedDetailScreenRoute _fromState(
          GoRouterState state) =>
      SettingsSecurityAccountRelatedDetailScreenRoute();

  String get location => GoRouteData.$location(
        '/settings/security/account/related/detail',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsPreferenceScreenRoute => GoRouteData.$route(
      path: '/settings/preference',
      factory: $SettingsPreferenceScreenRouteExtension._fromState,
    );

extension $SettingsPreferenceScreenRouteExtension
    on SettingsPreferenceScreenRoute {
  static SettingsPreferenceScreenRoute _fromState(GoRouterState state) =>
      SettingsPreferenceScreenRoute();

  String get location => GoRouteData.$location(
        '/settings/preference',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsPreferenceLanguageScreenRoute => GoRouteData.$route(
      path: '/settings/preference/language',
      factory: $SettingsPreferenceLanguageScreenRouteExtension._fromState,
    );

extension $SettingsPreferenceLanguageScreenRouteExtension
    on SettingsPreferenceLanguageScreenRoute {
  static SettingsPreferenceLanguageScreenRoute _fromState(
          GoRouterState state) =>
      SettingsPreferenceLanguageScreenRoute();

  String get location => GoRouteData.$location(
        '/settings/preference/language',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsPreferenceAppearanceScreenRoute => GoRouteData.$route(
      path: '/settings/preference/appearance',
      factory: $SettingsPreferenceAppearanceScreenRouteExtension._fromState,
    );

extension $SettingsPreferenceAppearanceScreenRouteExtension
    on SettingsPreferenceAppearanceScreenRoute {
  static SettingsPreferenceAppearanceScreenRoute _fromState(
          GoRouterState state) =>
      SettingsPreferenceAppearanceScreenRoute();

  String get location => GoRouteData.$location(
        '/settings/preference/appearance',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsPreferenceColorPreferenceScreenRoute =>
    GoRouteData.$route(
      path: '/settings/preference/color/preference',
      factory:
          $SettingsPreferenceColorPreferenceScreenRouteExtension._fromState,
    );

extension $SettingsPreferenceColorPreferenceScreenRouteExtension
    on SettingsPreferenceColorPreferenceScreenRoute {
  static SettingsPreferenceColorPreferenceScreenRoute _fromState(
          GoRouterState state) =>
      SettingsPreferenceColorPreferenceScreenRoute();

  String get location => GoRouteData.$location(
        '/settings/preference/color/preference',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsNetworkLineScreenRoute => GoRouteData.$route(
      path: '/settings/network/line',
      factory: $SettingsNetworkLineScreenRouteExtension._fromState,
    );

extension $SettingsNetworkLineScreenRouteExtension
    on SettingsNetworkLineScreenRoute {
  static SettingsNetworkLineScreenRoute _fromState(GoRouterState state) =>
      SettingsNetworkLineScreenRoute();

  String get location => GoRouteData.$location(
        '/settings/network/line',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsNotificationScreenRoute => GoRouteData.$route(
      path: '/settings/notification',
      factory: $SettingsNotificationScreenRouteExtension._fromState,
    );

extension $SettingsNotificationScreenRouteExtension
    on SettingsNotificationScreenRoute {
  static SettingsNotificationScreenRoute _fromState(GoRouterState state) =>
      SettingsNotificationScreenRoute();

  String get location => GoRouteData.$location(
        '/settings/notification',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsSupportScreenRoute => GoRouteData.$route(
      path: '/settings/support',
      factory: $SettingsSupportScreenRouteExtension._fromState,
    );

extension $SettingsSupportScreenRouteExtension on SettingsSupportScreenRoute {
  static SettingsSupportScreenRoute _fromState(GoRouterState state) =>
      SettingsSupportScreenRoute();

  String get location => GoRouteData.$location(
        '/settings/support',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsAboutUsScreenRoute => GoRouteData.$route(
      path: '/settings/about/us',
      factory: $SettingsAboutUsScreenRouteExtension._fromState,
    );

extension $SettingsAboutUsScreenRouteExtension on SettingsAboutUsScreenRoute {
  static SettingsAboutUsScreenRoute _fromState(GoRouterState state) =>
      SettingsAboutUsScreenRoute();

  String get location => GoRouteData.$location(
        '/settings/about/us',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $recordScreenRoute => GoRouteData.$route(
      path: '/record',
      factory: $RecordScreenRouteExtension._fromState,
    );

extension $RecordScreenRouteExtension on RecordScreenRoute {
  static RecordScreenRoute _fromState(GoRouterState state) =>
      RecordScreenRoute();

  String get location => GoRouteData.$location(
        '/record',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $webviewScreenRoute => GoRouteData.$route(
      path: '/webview',
      factory: $WebviewScreenRouteExtension._fromState,
    );

extension $WebviewScreenRouteExtension on WebviewScreenRoute {
  static WebviewScreenRoute _fromState(GoRouterState state) =>
      WebviewScreenRoute(
        uri: Uri.parse(state.uri.queryParameters['uri']!)!,
        title: state.uri.queryParameters['title'],
      );

  String get location => GoRouteData.$location(
        '/webview',
        queryParams: {
          'uri': uri.toString(),
          if (title != null) 'title': title,
        },
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $campaignScreenRoute => GoRouteData.$route(
      path: '/campaign',
      factory: $CampaignScreenRouteExtension._fromState,
    );

extension $CampaignScreenRouteExtension on CampaignScreenRoute {
  static CampaignScreenRoute _fromState(GoRouterState state) =>
      CampaignScreenRoute();

  String get location => GoRouteData.$location(
        '/campaign',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $widgetTestScreenRoute => GoRouteData.$route(
      path: '/widget_test',
      factory: $WidgetTestScreenRouteExtension._fromState,
    );

extension $WidgetTestScreenRouteExtension on WidgetTestScreenRoute {
  static WidgetTestScreenRoute _fromState(GoRouterState state) =>
      WidgetTestScreenRoute();

  String get location => GoRouteData.$location(
        '/widget_test',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $quickSurveyScreenRoute => GoRouteData.$route(
      path: '/quick/survey',
      factory: $QuickSurveyScreenRouteExtension._fromState,
    );

extension $QuickSurveyScreenRouteExtension on QuickSurveyScreenRoute {
  static QuickSurveyScreenRoute _fromState(GoRouterState state) =>
      QuickSurveyScreenRoute();

  String get location => GoRouteData.$location(
        '/quick/survey',
      );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $leaderboardScreenRoute => GoRouteData.$route(
      path: '/leaderboard',
      factory: $LeaderboardScreenRouteExtension._fromState,
    );
