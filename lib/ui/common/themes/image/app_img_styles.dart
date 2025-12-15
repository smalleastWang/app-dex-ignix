import 'package:ignix/generated/assets.gen.dart';
import 'package:flutter/material.dart';

@immutable
class AppImgStyles extends ThemeExtension<AppImgStyles> {
  static AppImgStyles getLight() {
    return AppImgStyles(
      loginLogo: Assets.images_icons_bg_link_desktop_wallet_dark,
      profileDeposit: Assets.images_icons_profile_deposit_light,
      profileWithdraw: Assets.images_icons_profile_withdraw_light,
      profileTradeRecords: Assets.images_icons_profile_trade_records_light,
      profileHistory: Assets.images_icons_profile_history_light,
      leaderboard: Assets.images_icons_ic_leaderboard_light,
      stats: Assets.images_icons_ic_stats_light,
      node: Assets.images_icons_ic_node_light,
      rewards: Assets.images_icons_ic_rewards_light,
      referrals: Assets.images_icons_ic_referrals_light,
      tipSvg: Assets.images_icons_ic_tip_light,
      emptyLogo: Assets.images_icons_ic_empty_data_logo_light,
      notLoginLogo: Assets.images_icons_ic_not_login_light,
      aboutUsLogo: Assets.images_icons_ic_settings_about_us_logo_light,
      referralsBkg: Assets.images_icons_bg_referrals_light,
      icTradeEmptyActivePosition: Assets.images_icons_ic_light_trade_empty_active_position,
      icTradeEmptyOpenOrder: Assets.images_icons_ic_light_trade_empty_open_order,
    );
  }

  static AppImgStyles getDark() {
    return AppImgStyles(
      loginLogo: Assets.images_icons_bg_link_desktop_wallet_dark,
      profileDeposit: Assets.images_icons_profile_deposit_dark,
      profileWithdraw: Assets.images_icons_profile_withdraw_dark,
      profileTradeRecords: Assets.images_icons_profile_trade_records_dark,
      profileHistory: Assets.images_icons_profile_history_dark,
      leaderboard: Assets.images_icons_ic_leaderboard_dark,
      stats: Assets.images_icons_ic_stats_dark,
      node: Assets.images_icons_ic_node_dark,
      rewards: Assets.images_icons_ic_rewards_dark,
      referrals: Assets.images_icons_ic_referrals_dark,
      tipSvg: Assets.images_icons_ic_tip_dark,
      emptyLogo: Assets.images_icons_ic_empty_data_logo_dark,
      notLoginLogo: Assets.images_icons_ic_not_login_dark,
      aboutUsLogo: Assets.images_icons_ic_settings_about_us_logo_dark,
      referralsBkg: Assets.images_icons_bg_referrals_dark,
      icTradeEmptyActivePosition: Assets.images_icons_ic_dark_trade_empty_active_position,
      icTradeEmptyOpenOrder: Assets.images_icons_ic_dark_trade_empty_open_order,
    );
  }

  final SvgGenImage loginLogo; // 登录logo

  final SvgGenImage profileDeposit;

  final SvgGenImage profileWithdraw;

  final SvgGenImage profileTradeRecords;

  final SvgGenImage profileHistory;

  final SvgGenImage leaderboard;

  final SvgGenImage stats;

  final SvgGenImage node;

  final SvgGenImage rewards;

  final SvgGenImage referrals;

  final SvgGenImage tipSvg;

  final SvgGenImage emptyLogo;

  final SvgGenImage notLoginLogo;

  final SvgGenImage aboutUsLogo;

  final AssetGenImage referralsBkg;

  final SvgGenImage icTradeEmptyActivePosition;
  final SvgGenImage icTradeEmptyOpenOrder;

  const AppImgStyles({
    required this.loginLogo,
    required this.profileDeposit,
    required this.profileWithdraw,
    required this.profileTradeRecords,
    required this.profileHistory,
    required this.leaderboard,
    required this.stats,
    required this.node,
    required this.rewards,
    required this.referrals,
    required this.tipSvg,
    required this.emptyLogo,
    required this.notLoginLogo,
    required this.aboutUsLogo,
    required this.referralsBkg,
    required this.icTradeEmptyActivePosition,
    required this.icTradeEmptyOpenOrder,
  });

  @override
  AppImgStyles copyWith({
    SvgGenImage? loginLogo,
    SvgGenImage? profileDeposit,
    SvgGenImage? profileWithdraw,
    SvgGenImage? profileTradeRecords,
    SvgGenImage? profileHistory,
    SvgGenImage? leaderboard,
    SvgGenImage? stats,
    SvgGenImage? node,
    SvgGenImage? rewards,
    SvgGenImage? referrals,
    SvgGenImage? tipSvg,
    SvgGenImage? emptyLogo,
    SvgGenImage? notLoginLogo,
    SvgGenImage? aboutUsLogo,
    AssetGenImage? referralsBkg,
    SvgGenImage? icTradeEmptyActivePosition,
    SvgGenImage? icTradeEmptyOpenOrder,
  }) {
    return AppImgStyles(
      loginLogo: loginLogo ?? this.loginLogo,
      profileDeposit: profileDeposit ?? this.profileDeposit,
      profileWithdraw: profileWithdraw ?? this.profileWithdraw,
      profileTradeRecords: profileTradeRecords ?? this.profileTradeRecords,
      profileHistory: profileHistory ?? this.profileHistory,
      leaderboard: leaderboard ?? this.leaderboard,
      stats: stats ?? this.stats,
      node: node ?? this.node,
      rewards: rewards ?? this.rewards,
      referrals: referrals ?? this.referrals,
      tipSvg: tipSvg ?? this.tipSvg,
      emptyLogo: emptyLogo ?? this.emptyLogo,
      notLoginLogo: notLoginLogo ?? this.notLoginLogo,
      aboutUsLogo: aboutUsLogo ?? this.aboutUsLogo,
      referralsBkg: referralsBkg ?? this.referralsBkg,
      icTradeEmptyActivePosition: icTradeEmptyActivePosition ?? this.icTradeEmptyActivePosition,
      icTradeEmptyOpenOrder: icTradeEmptyOpenOrder ?? this.icTradeEmptyOpenOrder,
    );
  }

  @override
  ThemeExtension<AppImgStyles> lerp(covariant ThemeExtension<AppImgStyles>? other, double t) {
    if (other is! AppImgStyles) return this;
    return AppImgStyles(
      loginLogo: loginLogo,
      profileDeposit: profileDeposit,
      profileWithdraw: profileWithdraw,
      profileTradeRecords: profileTradeRecords,
      profileHistory: profileHistory,
      leaderboard: leaderboard,
      stats: stats,
      node: node,
      rewards: rewards,
      referrals: referrals,
      tipSvg: tipSvg,
      emptyLogo: emptyLogo,
      notLoginLogo: notLoginLogo,
      aboutUsLogo: aboutUsLogo,
      referralsBkg: referralsBkg,
      icTradeEmptyActivePosition: icTradeEmptyActivePosition,
      icTradeEmptyOpenOrder: icTradeEmptyOpenOrder,
    );
  }
}
