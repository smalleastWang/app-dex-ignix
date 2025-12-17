// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'IGNIX';

  @override
  String get welcome_tips_1 => '省到极致，赚到颠覆';

  @override
  String get welcome_tips_2 => '0手续费，0滑点';

  @override
  String get welcome_skip_for_now => '暂时跳过';

  @override
  String get welcome_login => '登录';

  @override
  String get main_tab_discover => '主页';

  @override
  String get main_tab_trade => '交易';

  @override
  String get main_tab_market => '行情';

  @override
  String get main_tab_assets => '资产';

  @override
  String get login_log_in => '登录';

  @override
  String get login_select_login_method => '选择登录方式';

  @override
  String get login_tips => '选择合适的登录方式，并记住您的登录凭证以确保账户安全。';

  @override
  String get login_email => '通过电子邮件登录';

  @override
  String get login_desktop => '链接桌面钱包';

  @override
  String get login_coming_soon => '即将推出';

  @override
  String get login_connect_wallet => '连接钱包';

  @override
  String get login_with_email_log_in_with_email => '通过电子邮件登录';

  @override
  String get login_with_email_log_in_or_sign_up => '登录或注册';

  @override
  String get login_with_email_log_in => '登录';

  @override
  String get login_with_email_your_email => '您的电子邮件';

  @override
  String get login_with_email_hint_email => 'Your@email.com';

  @override
  String get login_with_email_error_invalid_email => '无效的电子邮件地址。';

  @override
  String get login_with_email_error_empty_email => '电子邮件为空。';

  @override
  String get login_with_email_verification_code => '验证码';

  @override
  String get login_with_email_hint_digits => '6位数字';

  @override
  String get login_with_email_error_empty_digits => '验证码为空。';

  @override
  String get login_with_email_error_invalid_digits => '无效的验证码。';

  @override
  String get login_with_email_tips_check_email_login_code => '检查您的电子邮件以获取登录码。';

  @override
  String get login_with_email_send_code => '发送验证码';

  @override
  String get login_with_email_resend => '重新发送';

  @override
  String get login_with_email_sending => '发送中...';

  @override
  String login_with_email_verify_code_countdown(Object second) {
    return '$second 秒';
  }

  @override
  String get login_with_email_verify_logging => '正在登录...';

  @override
  String get login_with_email_verify_login_failure => '登录失败';

  @override
  String get login_with_email_verify_login_success => '登录成功';

  @override
  String get login_with_email_loading_account => '登录中...';

  @override
  String get login_with_email_didnt_get_an_email => '没有收到邮件？';

  @override
  String get link_desktop_wallet_qr_link => 'QR码已扫描。';

  @override
  String get link_desktop_wallet_qr_pending => 'QR码已扫描，\n等待网页端确认。';

  @override
  String get link_desktop_wallet_protected_by_privy => '受Privy保护';

  @override
  String get link_desktop_wallet_protected_by_privy_info =>
      'Privy是一个去中心化的MPC钱包，所有资产均为自我托管';

  @override
  String get wc_login_issue_detected => '检测到登录问题';

  @override
  String get wc_try_vpn => '尝试其他登录方式或通过VPN连接';

  @override
  String get wc_other_methods => '其他方式';

  @override
  String get cancel => '取消';

  @override
  String get retry => '重试';

  @override
  String get details => '详情';

  @override
  String get deposit => '存币';

  @override
  String get withdraw => '提币';

  @override
  String get activity => '活动';

  @override
  String get node => '节点';

  @override
  String get node_buy_tips => '请在PC端 购买';

  @override
  String get total_balance => '总资产 (USD)';

  @override
  String get total_balance_hidden => '******';

  @override
  String total_balance_value(String totalBalance) {
    return '≈ $totalBalance';
  }

  @override
  String get no_data => '无数据';

  @override
  String get loading => '加载中...';

  @override
  String get coin_name => '币种名称';

  @override
  String get amount_usd_value => '数量 / USD价值';

  @override
  String get search_history => '搜索历史';

  @override
  String get not_now => '下次提示';

  @override
  String get i_accept => '我接受';

  @override
  String get discover_not_login => '省到极致，赚到颠覆\n0手续费，0滑点';

  @override
  String get discover_pairs => '交易对';

  @override
  String get discover_pairs_trending => '全部';

  @override
  String get discover_pairs_favorite => '收藏';

  @override
  String get discover_pairs_new_listing => '新上市';

  @override
  String get discover_pairs_meme => 'MEME币';

  @override
  String get discover_pairs_innovation => '高波动区';

  @override
  String get discover_pairs_innovation_zone_risk_alert => '高波动区风险提示';

  @override
  String get discover_pairs_innovation_zone_risk_alert_info =>
      '高波动区的币种由于受制于其自身流动性，会收取相对更高的利润分成比例。具体费率可通过利润分成计算器进行查询。同时，在采用固定费率模式时，也会相应产生更高的滑点成本。';

  @override
  String get discover_pairs_innovation_dont_show_again => '不再提醒';

  @override
  String get discover_pairs_innovation_confirm_to_procceed => '确认并继续';

  @override
  String get discover_pairs_24h_volume => '24小时成交量';

  @override
  String get discover_pairs_price => '价格';

  @override
  String get discover_pairs_24h_change => '24小时变化';

  @override
  String get discover_public_trade => '全局交易';

  @override
  String get discover_public_trades => '全局交易';

  @override
  String get discover_public_user => '用户';

  @override
  String get discover_public_pair => '交易对';

  @override
  String get discover_public_leverage => '杠杆';

  @override
  String get discover_public_size => '大小 (\$)';

  @override
  String get discover_public_collateral => '保证金';

  @override
  String get discover_public_entry_price => '开仓价';

  @override
  String get discover_public_exit_price => '平仓价';

  @override
  String get discover_public_pnl => '盈亏(\$)';

  @override
  String get discover_public_roe => '收益率(%)';

  @override
  String get discover_search_pairs => '搜索交易对';

  @override
  String get discover_search => '搜索';

  @override
  String get discover_search_popular => '热门搜索';

  @override
  String get discover_search_results => '搜索结果';

  @override
  String get discover_search_rank => '排名';

  @override
  String get discover_search_name => '名称';

  @override
  String get discover_search_last_price => '最新价格';

  @override
  String get discover_holding_coins => '持有的币种';

  @override
  String get discover_trade_now => '立即交易';

  @override
  String get discover_back => '返回';

  @override
  String get profile_assets => '资产';

  @override
  String get profile_balance => '余额';

  @override
  String get profile_positions => '持仓';

  @override
  String get profile_symbol => '交易对';

  @override
  String get profile_size => '仓位大小（\$）';

  @override
  String get profile_collateral => '保证金';

  @override
  String get profile_pnl => '盈亏';

  @override
  String get profile_roi => '收益率%';

  @override
  String get profile_referrals => '邀请返佣';

  @override
  String get profile_overview => '概览';

  @override
  String get profile_today_pnl => '今日盈亏';

  @override
  String profile_pnl_usdt(double pnl, double usdt) {
    return '$pnl USDT $usdt';
  }

  @override
  String get profile_asset => '资产';

  @override
  String get profile_trade_records => '交易记录';

  @override
  String get profile_history => '历史记录';

  @override
  String get profile_amount => '数量';

  @override
  String get profile_history_internal_transfer => '内部转账';

  @override
  String get profile_history_coin => '币种';

  @override
  String get profile_history_confirming => '确认中';

  @override
  String get profile_history_receive => '收到';

  @override
  String get profile_history_send => '发送';

  @override
  String get profile_history_user => '用户';

  @override
  String get profile_detail_action => '操作';

  @override
  String get profile_withdraw_mode => '提现模式';

  @override
  String get profile_withdraw_mode_on_chain_withdraw => '链上提现';

  @override
  String get profile_withdraw_mode_withdraw_coins =>
      '从IGINX提现到其他交易所/钱包。需要支付手续费。';

  @override
  String get profile_withdraw_mode_internal_withdrawal => '内部转账';

  @override
  String get profile_withdraw_mode_surf_internal_transfer =>
      'IGINX内部转账，通过IGINX用户ID发送，无需手续费。';

  @override
  String profile_withdraw_send(String value) {
    return '发送 $value';
  }

  @override
  String get profile_withdraw_send_user_id => '用户ID';

  @override
  String get profile_withdraw_send_enter_surf_user_id => '输入IGINX用户ID';

  @override
  String get profile_withdraw_send_withdrawal_amount => '提现金额';

  @override
  String get profile_withdraw_send_available => '可用';

  @override
  String get profile_withdraw_send_receive_amount => '到账金额';

  @override
  String get profile_withdraw_send_fee => '手续费';

  @override
  String get profile_deposit_amount => '充入金额';

  @override
  String get profile_deposit_minimum_addable => '最小可添加';

  @override
  String get profile_deposit_model => '充值模式';

  @override
  String get profile_deposit_direct_deposit => '直接充值';

  @override
  String get profile_deposit_direct_deposit_info => '复制充值地址，从其他中心化交易所或钱包转入资金';

  @override
  String get profile_deposit_cross_chain_deposit => '跨链充值';

  @override
  String get profile_deposit_cross_chain_deposit_info => '切换到对应区块链网络并通过钱包进行充值';

  @override
  String profile_deposit_estimated_deposit_time(String coinName) {
    return '$coinName网络预计充值到账时间：1~2分钟';
  }

  @override
  String profile_deposit_switch_to_deposit(String chainName) {
    return '切换至$chainName网络进行充值';
  }

  @override
  String get profile_deposit_approve_usdt => '授权USDT';

  @override
  String get profile_deposit_insufficient_balance => '余额不足';

  @override
  String get profile_transfer_search_coins => '搜索币种';

  @override
  String get profile_transfer_search => '搜索';

  @override
  String get profile_transfer_search_results => '搜索结果';

  @override
  String get profile_transfer_trending => '热门';

  @override
  String get profile_transfer_coin_list => '币种列表';

  @override
  String get profile_transfer_name => '名称';

  @override
  String profile_transfer_deposit_set(String value) {
    return '存币 $value';
  }

  @override
  String profile_transfer_withdraw_set(String value) {
    return '提币 $value';
  }

  @override
  String get profile_transfer_network => '网络';

  @override
  String get profile_transfer_network_choose => '请先选择网络';

  @override
  String get profile_transfer_contract_information => '合约信息';

  @override
  String get profile_transfer_choose_network => '选择网络';

  @override
  String get profile_transfer_choose_network_deposit_info =>
      '请注意，仅显示IGINX平台支持的网络，如果您通过其他网络存币，您的资产可能会丢失。';

  @override
  String get profile_transfer_deposit_address => '存币地址';

  @override
  String get profile_transfer_minimum_deposit => '最低存币';

  @override
  String profile_transfer_set(String value, String coinName) {
    return '> $value $coinName';
  }

  @override
  String get profile_transfer_contract_address => '合约地址';

  @override
  String get profile_transfer_contract_information_content =>
      '请确认该代币的合约地址与存币代币的合约地址相同。不同的合约地址可能导致资产损失。有关当前代币合约地址的详细信息，请复制以下链接并在浏览器中打开查看。';

  @override
  String get profile_transfer_i_understand => '我理解';

  @override
  String get profile_transfer_address => '地址';

  @override
  String get profile_transfer_long_press_to_paste => '长按粘贴';

  @override
  String get profile_transfer_withdrawal_amount => '提现金额';

  @override
  String get profile_transfer_available => '可用';

  @override
  String get profile_transfer_minium_withdrawal => '最低提现';

  @override
  String get profile_transfer_fee => '手续费';

  @override
  String get profile_transfer_withdrawal_tip =>
      '请注意，在UTC+8（新加坡时间）凌晨0点至上午9点之间提款申请可能需要更长时间处理';

  @override
  String get profile_transfer_receive_amount => '到账金额';

  @override
  String get profile_transfer_choose_network_withdraw_info =>
      '确保网络与提款地址匹配，否则资产可能会丢失。';

  @override
  String get profile_transfer_scan_qr_code => '扫描二维码';

  @override
  String get profile_transfer_upload_qr_code => '上传二维码';

  @override
  String get settings => '设置';

  @override
  String get settings_address => '地址/电子邮件:';

  @override
  String get settings_uid => 'UID:';

  @override
  String get referrals => '推荐';

  @override
  String get referrals_share_now => '立即分享';

  @override
  String get referrals_look_rule => '查看返佣规则';

  @override
  String get settings_preference => '偏好';

  @override
  String get settings_security => '安全';

  @override
  String get settings_notification_settings => '通知设置';

  @override
  String get settings_support => '支持';

  @override
  String get settings_about_us => '关于我们';

  @override
  String get settings_log_out => '退出登录';

  @override
  String get referrals_earn_commissions => '赚取佣金';

  @override
  String get settings_account_type => '账号类型:';

  @override
  String get settings_account_wallet => '钱包:';

  @override
  String get settings_surf_address => 'IGINX地址:';

  @override
  String get settings_wallet => 'Wallet';

  @override
  String get settings_email => 'Email';

  @override
  String get settings_edit_avatar => '编辑头像';

  @override
  String get settings_edit_avatar_info => '点击下面的“从手机相册选择”按钮来更改您的个人照片。';

  @override
  String get settings_edit_avatar_btn => '从手机相册选择';

  @override
  String get settings_cancel => '取消';

  @override
  String get settings_edit_nickname => '编辑昵称';

  @override
  String get settings_nickname => '昵称';

  @override
  String get settings_current_nickname => '当前昵称';

  @override
  String get settings_new_nickname => '新昵称';

  @override
  String get settings_edit_nickname_info => '请输入您的新昵称';

  @override
  String get settings_edit_nickname_confirm => '确认';

  @override
  String get settings_edit_nickname_error =>
      '昵称支持输入1到8中英文字符、数字、下划线或句点的组合，不支持特殊字符，如#、@、!、%、空格等，不区分大小写';

  @override
  String get referrals_your_referral_code => '您的推荐码:';

  @override
  String get referrals_your_referral_link => '您的推荐链接:';

  @override
  String get referrals_your_referral_qr_code => '你的推荐二维码:';

  @override
  String get referrals_referral_qr_code => '推荐二维码';

  @override
  String get referrals_my_inviter => '我的邀请人:';

  @override
  String get referrals_bindable => '可绑定';

  @override
  String get referrals_total_rebates => '总返佣 (\$)';

  @override
  String get referrals_my_rebates => '我的返佣 (\$)';

  @override
  String get referrals_today_rebates => '今日返佣 (\$)';

  @override
  String get referrals_direct_indirect => '直接推荐/间接推荐';

  @override
  String get referrals_profit_share_referral_rete => '盈利分成返佣比例';

  @override
  String get referrals_flat_fee_referral_rete => '固定手续费返佣比例';

  @override
  String get referrals_referral_rete => '推荐费率';

  @override
  String get referrals_rebates_type => '返佣类型';

  @override
  String get referrals_trading_volume => '交易量 (\$)';

  @override
  String get referrals_fixed_fee => '固定手续费 (\$)';

  @override
  String get referrals_profit_sharing => '盈利分成 (\$)';

  @override
  String get referrals_earn_points => '获得积分';

  @override
  String get referrals_total_flat_fee => '固定手续费返佣 (\$)';

  @override
  String get referrals_total_profit_share => '总盈利分成 (\$)';

  @override
  String get referrals_total_winnings => '盈利分成返佣 (\$)';

  @override
  String get referrals_my_invite_data => '我的邀请数据';

  @override
  String get referrals_my_points_data => '我的积分数据';

  @override
  String get referrals_total_revenue => '总收益 (\$)';

  @override
  String get referrals_total_points => '总积分';

  @override
  String get referrals_points_balance => '积分余额';

  @override
  String get referrals_today_points => '今日新增积分';

  @override
  String get referrals_invitee_list => '被邀请人列表';

  @override
  String get referrals_rebates_history => '返佣历史';

  @override
  String get referrals_user_id => '用户 UID';

  @override
  String get referrals_invitation_time => '邀请时间';

  @override
  String get referrals_time => '时间';

  @override
  String get referrals_nickname => '昵称';

  @override
  String get referrals_rebates_rebates => '返佣金额';

  @override
  String get referrals_sheet_referral_code => '推荐码';

  @override
  String get referrals_sheet_bind => '绑定';

  @override
  String get referrals_sheet_your_inviter_code => '上级推荐码';

  @override
  String get referrals_sheet_info => '请输入上级邀请人的推荐码（8位字母数字组合，在他的返佣页面查看）。';

  @override
  String get referrals_info_1 => '已加入SURF邀请返佣，点击查看更多';

  @override
  String get referrals_info_2 => '返佣管理面板';

  @override
  String get settings_preferences => '偏好';

  @override
  String get settings_preferences_language => '语言';

  @override
  String get settings_preferences_language_en => 'English';

  @override
  String get settings_preferences_language_zh => '简体中文';

  @override
  String get settings_preferences_language_tl => 'ภาษาไทย';

  @override
  String get settings_preferences_appearance => '外观';

  @override
  String get settings_preferences_appearance_dark_mode => '暗色模式';

  @override
  String get settings_preferences_appearance_light_mode => '亮色模式';

  @override
  String get settings_preferences_appearance_system_mode => '跟随系统';

  @override
  String get settings_preferences_appearance_system => '跟随系统';

  @override
  String get settings_preferences_appearance_dark => '暗色';

  @override
  String get settings_preferences_appearance_light => '亮色';

  @override
  String get settings_preferences_color_preference => '颜色偏好';

  @override
  String get settings_preferences_color_preference_green_up => '上涨绿色/下跌红色';

  @override
  String get settings_preferences_color_preference_green_down => '下跌绿色/上涨红色';

  @override
  String get settings_security_account_related => '账户相关';

  @override
  String get settings_security_logged_in_devices => '已登录设备';

  @override
  String get settings_security_account_related_current_login_device => '当前登录设备';

  @override
  String get settings_security_account_related_device_details => '设备详情';

  @override
  String get settings_security_account_related_application => '应用程序';

  @override
  String get settings_security_account_related_ip_address => 'IP地址';

  @override
  String get settings_security_account_related_location => '位置';

  @override
  String get settings_security_account_related_login_time => '登录时间';

  @override
  String get settings_security_account_related_tip_info => '位置基于IP地址估算，可能不准确。';

  @override
  String get settings_notification_settings_info => '开启消息通知，及时了解仓位状态和平台更新。';

  @override
  String get settings_notification_settings_position_status => '仓位状态';

  @override
  String get settings_notification_settings_position_status_info =>
      '盈利/亏损和清算的通知';

  @override
  String get settings_notification_settings_new_listing => '新币上架的通知';

  @override
  String get settings_notification_settings_new_listing_info => '新币上架的通知';

  @override
  String get settings_support_telegram => 'Telegram';

  @override
  String get settings_support_x => 'X';

  @override
  String get settings_support_docs => '文档';

  @override
  String settings_support_open_error(String value) {
    return '无法打开 $value';
  }

  @override
  String get settings_about_us_terms_of_use => '使用条款';

  @override
  String get settings_about_us_check_update => '检查更新';

  @override
  String get settings_about_us_check_update_info => '未找到更新版本。';

  @override
  String get settings_about_us_check_update_ok => '确定';

  @override
  String get settings_network_line => '网络线路';

  @override
  String settings_network_line_num(int number) {
    return '网络线路 $number';
  }

  @override
  String settings_line_num(int number) {
    return '线路 $number';
  }

  @override
  String get stats => '统计数据';

  @override
  String get stats_trade => '交易';

  @override
  String get stats_leaderboard => '排行榜';

  @override
  String get stats_fee_savings => '手续费节省';

  @override
  String get stats_total_trading_volume => '总交易量';

  @override
  String get stats_platform_total_fee_savings => '平台累计节省手续费';

  @override
  String get stats_my_total_fee_savings => '我的累计节省手续费';

  @override
  String get stats_total_traders => '交易用户数';

  @override
  String get stats_platform_pairs_data => '平台交易对数据';

  @override
  String get stats_my_pairs_data => '我的交易对数据';

  @override
  String get stats_total_profit_share => '总盈利分成';

  @override
  String get stats_effective_fee_rate => '实际费率';

  @override
  String get stats_daily_trading_volume => '每日交易量';

  @override
  String get stats_daily_traders => '每日交易员';

  @override
  String stats_highest(String value) {
    return '最高: $value';
  }

  @override
  String stats_lowest(String value) {
    return '最低: $value';
  }

  @override
  String stats_data_updated_every_mins(String value) {
    return '每$value分钟更新一次数据';
  }

  @override
  String get stats_top_trades => '单笔盈利';

  @override
  String get stats_top_traders => '交易员榜';

  @override
  String get stats_top_referrers => '返佣榜';

  @override
  String get stats_top_gainers => '盈利榜';

  @override
  String get stats_top_donors => '贡献榜';

  @override
  String get stats_pnl => '盈亏';

  @override
  String get stats_1d => '1天';

  @override
  String get stats_7d => '7天';

  @override
  String get stats_1m => '1个月';

  @override
  String get stats_all_time => '全部时间';

  @override
  String get stats_rank => '排名';

  @override
  String get stats_user => '用户';

  @override
  String get stats_pair => '交易对';

  @override
  String get stats_leverage => '杠杆';

  @override
  String get stats_size => '规模 (\$)';

  @override
  String get stats_roi => '收益率';

  @override
  String get stats_referral_level => '推荐等级';

  @override
  String get stats_invitees_count => '邀请人数';

  @override
  String get stats_rebate => '返佣';

  @override
  String get stats_contest => '比赛';

  @override
  String get stats_competition_rules => '比赛规则';

  @override
  String get stats_max_open_interest => '最大持仓数量';

  @override
  String get stats_avg_entry_price => '平均开仓价格';

  @override
  String get stats_avg_exit_price => '平均平仓价格';

  @override
  String get stats_realized_pnl => '已实现盈亏';

  @override
  String get stats_realized_roi => '已实现收益率％';

  @override
  String get stats_trading_competition_rules => '交易比赛规则';

  @override
  String get stats_competition_rules_1 => '比赛时间：8月14日16:00至8月21日16:00(UTC+8)';

  @override
  String get stats_competition_rules_2 => '排名资格:';

  @override
  String get stats_competition_rules_22 => '排名基于投资回报率 (ROI%)';

  @override
  String get stats_competition_rules_23 => '仓位保证金须不少于 10美元';

  @override
  String get stats_competition_rules_24 => '仅限使用逐仓模式的仓位';

  @override
  String get stats_competition_rules_25 => '仅统计已全平的仓位';

  @override
  String get stats_competition_rules_26 => '持仓期间如有移除保证金行为，将取消排名资格';

  @override
  String text_field_please_enter_your(String value) {
    return '请输入您的 $value.';
  }

  @override
  String text_field_empty(String value) {
    return '空$value。';
  }

  @override
  String text_field_invalid(String value) {
    return '无效$value。';
  }

  @override
  String get trade_pair_selector_hint_search_pairs => '搜索交易对';

  @override
  String get trade_collateral_selector_hint_search_collateral_type => '搜索保证金类型';

  @override
  String get record_record => '记录';

  @override
  String get record_trade_history => '交易历史';

  @override
  String get record_transaction_history => '流水历史';

  @override
  String get open_long => '做多开仓';

  @override
  String get close_short => '做空平仓';

  @override
  String get open_short => '做空开仓';

  @override
  String get close_long => '做多平仓';

  @override
  String get position_mode_one_way => '单向';

  @override
  String get position_mode_hedge => '对冲';

  @override
  String get position_mode_atomic => '原子';

  @override
  String get order_type_market_order => '市价单';

  @override
  String get order_type_limit_order => '限价单';

  @override
  String get order_type_stop_limit_order => '限价止盈止损订单';

  @override
  String get order_type_stop_market_order => '市价止盈止损订单';

  @override
  String get order_type_trailing_stop_order => '移动止盈止损订单';

  @override
  String get order_type_market => '市价';

  @override
  String get order_type_limit => '限价';

  @override
  String get order_type_stop_limit => '限价止盈止损';

  @override
  String get order_type_stop_market => '市价止盈止损';

  @override
  String get order_type_trailing_stop => '移动止盈止损';

  @override
  String get order_type_reverse => '反向开仓';

  @override
  String get position_type_isolated => '逐仓';

  @override
  String get position_type_cross => '全仓';

  @override
  String get fee_mode => '费率模式：';

  @override
  String get fee_mode_pnl => '盈利分成';

  @override
  String get fee_mode_flat => '固定费率';

  @override
  String get transaction_type_flat_fee => '固定费率(开仓)';

  @override
  String get transaction_type_margin => '保证金';

  @override
  String get transaction_type_funding_fee => '资金费';

  @override
  String get transaction_type_share_pnl => '盈利分成';

  @override
  String get transaction_type_pnl => '已实现盈亏';

  @override
  String get transaction_type_add_margin => '增加保证金';

  @override
  String get transaction_type_sl_fee => '止损费';

  @override
  String get transaction_type_remove_margin => '减少保证金';

  @override
  String get transaction_type_add_voucher => '体验金充值';

  @override
  String get transaction_type_slippage_fee => '滑点(开仓)';

  @override
  String get transaction_type_liquidation_fee => '爆仓费';

  @override
  String get link_desktop_wallet => '链接桌面钱包';

  @override
  String get scan_qr_ode => '扫描二维码';

  @override
  String get scan_qr_ode_info => '在桌面上点击右上角的扫描图标生成要扫描的二维码。';

  @override
  String get login_successful => '登录成功！';

  @override
  String get trade_order_market_order => '市价单';

  @override
  String get trade_order_limit_order => '限价单';

  @override
  String get trade_open_order_type_position_size => '仓位大小';

  @override
  String get trade_open_order_type_collateral => '保证金价值';

  @override
  String get trade_amount => '数量';

  @override
  String get trade_price => '价格';

  @override
  String get trade_pnl_selector => '盈亏';

  @override
  String get trade_order_submitted_successfully => '订单提交成功！';

  @override
  String get trade_retry => '重试';

  @override
  String get trade_tp_sl => '止盈止损';

  @override
  String get trade_basic_mode => '基础模式';

  @override
  String get trade_market => '市价';

  @override
  String get trade_usdt => 'USDT';

  @override
  String get trade_collateral => '保证金';

  @override
  String get trade_avl_collateral => '可用保证金：';

  @override
  String get trade_collateral_value => '保证金价值：';

  @override
  String get trade_long => '做多';

  @override
  String get trade_short => '做空';

  @override
  String get trade_active_positions => '持仓';

  @override
  String get trade_open_orders => '挂单';

  @override
  String get trade_order_book => '订单簿';

  @override
  String get trade_symbol => '交易对';

  @override
  String get trade_size_leverage => '数量 / 杠杆';

  @override
  String get trade_pnl => '盈亏 (\$)';

  @override
  String get trade_action => '操作';

  @override
  String get trade_reverse => '反向';

  @override
  String get trade_close => '平仓';

  @override
  String get trade_entry_price => '入场价';

  @override
  String get trade_cancel => '取消';

  @override
  String get trade_settings => '设置';

  @override
  String get welcome_welcome_to_surf => '欢迎来到 IGNIX';

  @override
  String get welcome_email_login => '邮箱登录';

  @override
  String get welcome_connect_wallet => '连接钱包';

  @override
  String get login_with_email_email_send_failed => '邮件发送失败，请再试一次';

  @override
  String get login_with_email_enter_your_email => '输入您的电子邮件';

  @override
  String get login_with_email_confirm => '确认';

  @override
  String get login_with_email_privy_info => 'Privy是一个去中心化的MPC钱包，所有资产均为自我托管';

  @override
  String get login_with_verify_email_please_enter_verification_code_1 =>
      '请输入验证码';

  @override
  String get login_with_verify_email_please_enter_verification_code_2 => '请检查 ';

  @override
  String get login_with_verify_email_please_enter_verification_code_3 =>
      ' 中 privy.io 发送的验证码并在下方输入';

  @override
  String get login_with_verify_email_resend_code => '重新发送验证码';

  @override
  String get trade_history_realized_pnl => '已实现盈亏';

  @override
  String get trade_history_state => '状态';

  @override
  String get trade_history_size => '数量';

  @override
  String get trade_history_executed => '已执行';

  @override
  String get trade_history_type => '类型';

  @override
  String get trade_history_action => '操作';

  @override
  String get trade_history_execution_price => '执行价格';

  @override
  String get trade_history_collateral => '保证金';

  @override
  String get trade_history_fee => '手续费';

  @override
  String get trade_history_funding_fee => '资金费';

  @override
  String get transaction_history_type => '类型';

  @override
  String get transaction_history_currency => '币种';

  @override
  String get transaction_history_amount => '金额';

  @override
  String get version_app_update_required => '新版本更新';

  @override
  String get version_not_now => '下次更新';

  @override
  String get version_update_web => '打开浏览器更新';

  @override
  String get version_update_app => '应用内更新';

  @override
  String get version_update_ios => '立即更新';

  @override
  String get version_upgrading => '升级中';

  @override
  String get version_upgrading_please_wait => '升级中，请稍等';

  @override
  String get version_downloading => '下载中...';

  @override
  String get version_update_failed => '升级失败!';

  @override
  String get version_update_failed_info => '获取数据失败，请重试。';

  @override
  String get version_re_download => '重新下载';

  @override
  String get pullUpToLoadMore => '上划加载更多。';

  @override
  String get loadFailure => '加载失败';

  @override
  String get releaseToLoadMore => '释放加载更多';

  @override
  String get updated => '已更新';

  @override
  String get trade_kline_interval_1s => '1秒';

  @override
  String get trade_kline_interval_1m => '1分钟';

  @override
  String get trade_kline_interval_5m => '5分钟';

  @override
  String get trade_kline_interval_15m => '15分钟';

  @override
  String get trade_kline_interval_30m => '30分钟';

  @override
  String get trade_kline_interval_1h => '1小时';

  @override
  String get trade_kline_interval_2h => '2小时';

  @override
  String get trade_kline_interval_4h => '4小时';

  @override
  String get trade_kline_interval_6h => '6小时';

  @override
  String get trade_kline_interval_12h => '12小时';

  @override
  String get trade_kline_interval_1d => '1天';

  @override
  String get trade_kline_interval_3d => '3天';

  @override
  String get trade_kline_interval_5d => '5天';

  @override
  String get trade_kline_interval_week => '1周';

  @override
  String get trade_kline_select_granularity => '选择时间';

  @override
  String get trade_kline_select_granularity_more => '更多';

  @override
  String get trade_kline_time => '时间';

  @override
  String get trade_kline_open => '开盘';

  @override
  String get trade_kline_high => '最高';

  @override
  String get trade_kline_low => '最低';

  @override
  String get trade_kline_change_amount => '涨跌额';

  @override
  String get trade_kline_change_percent => '涨跌幅';

  @override
  String get trade_kline_close => '收盘';

  @override
  String get trade_position_detail_pnl_roe => 'PNL(ROE%)';

  @override
  String get trade_position_detail_size => '仓位大小';

  @override
  String get trade_position_detail_collateral => '保证金';

  @override
  String get trade_position_detail_tp_sl => '止盈止损';

  @override
  String get trade_position_detail_entry_price => '开仓价格';

  @override
  String get trade_position_detail_funding_fee => '资金费';

  @override
  String get trade_position_detail_index_price => '指数价格';

  @override
  String get trade_position_detail_liq_price => '强平价';

  @override
  String get trade_position_detail_reverse => '反向';

  @override
  String get trade_position_detail_market => '市价';

  @override
  String get trade_position_detail_share => '分享';

  @override
  String get trade_share_position_entry_price => '开仓价格';

  @override
  String get trade_share_position_current_price => '当前价格';

  @override
  String get trade_share_position_execution_price => '执行价格';

  @override
  String get trade_share_position_collateral_asset => '保证金资产';

  @override
  String get trade_share_position_referral_code => '推荐码: ';

  @override
  String get trade_share_position_trade_with_0_fees_on_surf => '在IGINX 0手续费交易!';

  @override
  String get trade_share_position_download => '下载';

  @override
  String get trade_share_position_download_image_permission_denied =>
      '下载图片权限拒绝';

  @override
  String get trade_share_position_download_image_success => '下载图片成功';

  @override
  String get trade_share_position_share_failed => '分享失败';

  @override
  String get trade_share_position_share_image => '分享页面';

  @override
  String get trade_share_position_long => '开多';

  @override
  String get trade_share_position_short => '开空';

  @override
  String get trade_share_position_pnl_share => '盈利分享';

  @override
  String get trade_update_open_order_tp_sl => '更新止盈/止损';

  @override
  String get trade_update_open_order_tp_sl_price => '价格';

  @override
  String get trade_update_open_order_tp_sl_take_profit => '止盈';

  @override
  String get trade_update_open_order_tp_sl_pnl => '盈亏';

  @override
  String get trade_update_open_order_tp_sl_est_profit => '预估盈利';

  @override
  String get trade_update_open_order_tp_sl_trigger_price => '触发价';

  @override
  String get trade_update_open_order_tp_sl_stop_loss => '止损';

  @override
  String get trade_update_open_order_tp_sl_est_loss => '预估止损';

  @override
  String get trade_update_open_order_tp_sl_clear_all => '清空';

  @override
  String get trade_update_open_order_tp_sl_remove_tp_sl_order =>
      '取消止盈止损单, 清空价格点击\"确定\" 按钮.';

  @override
  String get trade_update_open_order_tp_sl_index_price => '指数价格';

  @override
  String
      get trade_update_open_order_tp_sl_take_profit_price_for_this_trade_should_be =>
          '止盈单价格需要';

  @override
  String get trade_update_open_order_tp_sl_higher => '大于';

  @override
  String get trade_update_open_order_tp_sl_lower => '小于';

  @override
  String
      get trade_update_open_order_tp_sl_stop_loss_price_for_this_trade_should_be =>
          '止损价需要小于';

  @override
  String get trade_update_open_order_tp_sl_confirm => '确认';

  @override
  String get trade_adjust_leverage => '调整杠杆';

  @override
  String get trade_adjust_leverage_hint_text_leverage => '杠杆';

  @override
  String get trade_adjust_leverage_clear => '清空';

  @override
  String get trade_adjust_leverage_confirm => '确认';

  @override
  String get trade_basic_mode_open => '开仓';

  @override
  String get trade_basic_mode_close => '平仓';

  @override
  String get trade_basic_mode_order_detail => '订单详情';

  @override
  String get trade_basic_mode_position_size => '仓位大小';

  @override
  String get trade_basic_mode_collateral_amount => '保证金资产';

  @override
  String trade_basic_mode_fee(String coinName) {
    return '手续费($coinName)';
  }

  @override
  String trade_basic_mode_flat_fee(String coinName) {
    return '固定手续费($coinName)';
  }

  @override
  String trade_basic_mode_slippage_fee(String coinName) {
    return '滑点($coinName)';
  }

  @override
  String get trade_basic_mode_cross_margin_review => '全仓概览';

  @override
  String get trade_basic_mode_cross_margin_equity => '全仓权益';

  @override
  String get trade_basic_mode_cross_margin_upnl => '全仓未实现盈亏';

  @override
  String get trade_basic_mode_cross_margin_leverage => '全仓杠杆';

  @override
  String get trade_basic_mode_margin_health => '保证金健康';

  @override
  String get trade_basic_mode_available_collateral => '可用保证金';

  @override
  String get trade_basic_mode_collateral_value => '保证金价值:';

  @override
  String get trade_basic_mode_tp_sl => '止盈/止损';

  @override
  String get trade_basic_mode_take_profit => '止盈';

  @override
  String get trade_basic_mode_price => '价格';

  @override
  String get trade_basic_mode_pnl => '盈亏';

  @override
  String get trade_basic_mode_long_price => '做多(价格):';

  @override
  String get trade_basic_mode_short_price => '做空(价格):';

  @override
  String get trade_basic_mode_stop_loss => '止损';

  @override
  String get trade_basic_mode_long_pnl => '做多(盈亏):';

  @override
  String get trade_basic_mode_short_pnl => '做空(盈亏):';

  @override
  String get trade_basic_mode_open_long => '做多';

  @override
  String get trade_basic_mode_open_short => '做空';

  @override
  String get trade_basic_mode_max => '最大';

  @override
  String get trade_basic_mode_available => '可用:';

  @override
  String get trade_basic_mode_close_long => '平多';

  @override
  String get trade_basic_mode_close_short => '平空';

  @override
  String get trade_adjust_collateral => '调整保证金';

  @override
  String get trade_adjust_collateral_add => '增加';

  @override
  String get trade_adjust_collateral_remove => '减少';

  @override
  String get trade_adjust_collateral_amount => '数量';

  @override
  String get trade_adjust_collateral_addable => '可增加';

  @override
  String get trade_adjust_collateral_removable => '可减少';

  @override
  String get trade_adjust_collateral_collateral => '保证金';

  @override
  String get trade_adjust_collateral_leverage => '杠杆';

  @override
  String get trade_adjust_collateral_cost => '支付';

  @override
  String get trade_adjust_collateral_receive => '收到';

  @override
  String get trade_update_position_tp_sl => '更新止盈止损';

  @override
  String get trade_update_position_tp_sl_take_profit => '止盈';

  @override
  String get trade_update_position_tp_sl_price => '价格';

  @override
  String get trade_update_position_tp_sl_pnl => '盈亏';

  @override
  String get trade_update_position_tp_sl_est_profit => '预估盈利';

  @override
  String get trade_update_position_tp_sl_trigger_price => '触发价';

  @override
  String get trade_update_position_tp_sl_stop_loss => '止损';

  @override
  String get trade_update_position_tp_sl_est_loss => '预估亏损';

  @override
  String get trade_update_position_tp_sl_clear_all => '清空';

  @override
  String get trade_update_position_tp_sl_clear_all_description =>
      '要删除止盈止损订单，请清除价格并点击“确认”按钮。';

  @override
  String get trade_update_position_tp_sl_index_price => '指数价格';

  @override
  String get trade_update_position_tp_sl_liq_price => '强平价';

  @override
  String get trade_update_position_tp_sl_confirm => '确认';

  @override
  String get trade_margin_mode => '保证金模式';

  @override
  String get trade_margin_mode_cross => '全仓';

  @override
  String get trade_margin_mode_cross_description =>
      '同一保证金资产的所有仓位共享保证金余额。当全仓账户健康值低于1时，将触发清算，对应保证金币种的可用余额及相关未平仓仓位全部被清算。';

  @override
  String get trade_margin_mode_isolated => '逐仓';

  @override
  String get trade_margin_mode_isolated_description =>
      '开仓时直接从保证金余额扣除所需保证金，每笔仓位独立风控。当多仓最新价格低于强平价，或空仓最新价格高于强平价时，将触发清算。';

  @override
  String get trade_failure_collateral_need_enter => '需输入保证金';

  @override
  String get trade_failure_insufficient_balance => '余额不足';

  @override
  String get trade_failure_limit_order_need_enter_price => '限价单需输入价格';

  @override
  String get trade_failure_submit_open_order => '提交开仓订单失败';

  @override
  String get trade_success_submit_open_order => '开仓订单提交成功';

  @override
  String get trade_failure_submit_close_order => '提交平仓订单失败';

  @override
  String get trade_failure_no_position_for_close => '无仓位可平仓';

  @override
  String trade_failure_fee_mode_no_switch(String mode) {
    return '当前账户在「$mode模式」有持仓，请先平仓后再切换。';
  }

  @override
  String trade_failure_position_mode_no_switch(String mode) {
    return '当前账户在「$mode模式」有持仓，请先平仓后再切换。';
  }

  @override
  String get trade_open_order_details => '挂单详情';

  @override
  String get trade_success_update_tp_sl => '止盈止损更新成功！';

  @override
  String get trade_success_submit_close_order => '平仓订单提交成功！';

  @override
  String get trade_open_order_details_type => '类型';

  @override
  String get trade_open_order_details_direction => '方向';

  @override
  String get trade_open_order_details_open_long => '做多开仓';

  @override
  String get trade_open_order_details_open_short => '做空开仓';

  @override
  String get trade_open_order_details_size => '仓位大小';

  @override
  String get trade_open_order_details_collateral => '保证金';

  @override
  String get trade_open_order_details_ask_price => '价格';

  @override
  String get trade_open_order_details_tp_sl => '止盈/止损';

  @override
  String get trade_open_order_details_cancel => '取消';

  @override
  String get trade_position_mode => '持仓模式';

  @override
  String get trade_position_mode_one_way => '单向模式';

  @override
  String get trade_position_mode_one_way_description =>
      '在单向模式下，同一交易对只能持有单个方向的仓位。';

  @override
  String get trade_position_mode_hedge => '对冲模式';

  @override
  String get trade_position_mode_hedge_description =>
      '在对冲模式下，同一交易对可以同时持有多空两个方向的仓位。';

  @override
  String get trade_position_mode_atomic => '原子模式';

  @override
  String get trade_position_mode_atomic_description => '原子模式下每笔开仓下单都会形成一个独立仓位';

  @override
  String get trade_price_info_24h_volume => '24小时成交量:';

  @override
  String get trade_price_info_funding => '资金费:';

  @override
  String get trade_price_info_countdown => '倒计时:';

  @override
  String get error_oops_something_went_wrong => '出错了。';

  @override
  String get error_retry => '重试';

  @override
  String get trade_active_position_failure_submit_close_order => '平仓订单提交失败';

  @override
  String get trade_active_position_success_submit_close_order => '平仓订单提交成功';

  @override
  String get trade_active_position_failure_submit_reverse_order => '反向订单提交失败';

  @override
  String get trade_active_position_success_submit_reverse_order => '反向订单提交成功';

  @override
  String get trade_open_order_failure_cancel_order => '取消订单失败';

  @override
  String get trade_open_order_success_cancel_order => '取消订单成功';

  @override
  String get transaction_history_learn_more => '了解更多 >';

  @override
  String get adv_surf_trading_competition => 'IGNIX 交易比赛';

  @override
  String get adv_surf_trading_competition_info =>
      '交易比赛火热进行中！使用超过 10 USDT 保证金即可参加。';

  @override
  String get adv_campaign => '活动';

  @override
  String get adv_surf_rewards_campagin => 'IGNIX 奖励活动';

  @override
  String adv_surf_rewards_campagin_info(String value) {
    return 'IGNIX 奖励活动现已开启！完成任务，最高可获得 $value USDT 体验金。';
  }

  @override
  String get adv_my_tasks => '我的任务';

  @override
  String get adv_distributed => '已发放';

  @override
  String get adv_progress_deposit => '充值进度：';

  @override
  String get adv_progress_volume => '交易量进度：';

  @override
  String get adv_pending_completion => '待完成...';

  @override
  String adv_task(String value1, String value2) {
    return '总充值 ≥ $value1 USDT → 获得 $value2 USDT 体验金';
  }

  @override
  String adv_task_2(String value1, String value2) {
    return '总充值 ≥$value1 USDT + 1 笔有效交易 → 获得 $value2 USDT 体验金';
  }

  @override
  String adv_task_3(String value1, String value2, String value3) {
    return '总充值 ≥$value1 USDT + $value2 有效交易量 → 获得 $value3 USDT 体验金';
  }

  @override
  String get adv_reward_terms => '奖励规则';

  @override
  String get adv_eligibility => '参与资格：';

  @override
  String get adv_event_period => '活动时间：';

  @override
  String get adv_trial_funds_distribution => '体验金发放：';

  @override
  String get adv_valid_trading_volume_definition => '有效交易量定义：';

  @override
  String get adv_trial_funds_usage => '体验金使用说明：';

  @override
  String get adv_eligibility_info => '所有IGINX用户。';

  @override
  String get adv_trial_funds_distribution_info =>
      '奖励将按任务逐项发放。完成指定任务后，体验金将自动发放至您的账户余额。';

  @override
  String get adv_valid_trading_volume_definition_info => '分润模式：仅统计单笔波动率>0.1%';

  @override
  String get adv_valid_trading_volume_definition_info_2 => '固定手续费模式：所有交易均视为有效';

  @override
  String get adv_trial_funds_usage_info_1 => '仅可作为合约交易保证金使用';

  @override
  String get adv_trial_funds_usage_info_2 => '平仓时';

  @override
  String get adv_trial_funds_usage_info_3 => '✓ 已用体验金将被销毁';

  @override
  String get adv_trial_funds_usage_info_4 => '✓ 盈利（如有）可提现';

  @override
  String get network_latency_error => '网络线路切换提醒';

  @override
  String network_latency_error_info(String latency) {
    return '您当前的网络线路延迟为 $latency 毫秒，可能会影响您的交易体验，请切换至最佳网络线路。';
  }

  @override
  String get network_latency_ok => 'Switch to Optimal Network Line';

  @override
  String get roi_calculator_dialog_title => '平仓时按利润的一定比例收取了浮动费用';

  @override
  String get roi_calculator_dialog_desc_1 => '查看';

  @override
  String get roi_calculator_dialog_desc_2 => '投资回报率计算器';

  @override
  String get roi_calculator_dialog_desc_3 => '了解更多详情';

  @override
  String get roi_calculator_dialog_close => '关闭';

  @override
  String trade_position_detail_no_found_position(String positionId) {
    return '未找到仓位($positionId)';
  }

  @override
  String get trade_position_detail_failure_submit_tpsl => '更新止盈止损失败';

  @override
  String get trade_position_detail_success_submit_tpsl => '更新止盈止损成功';

  @override
  String get trade_position_detail_failure_submit_add_collateral => '添加保证金失败';

  @override
  String get trade_position_detail_success_submit_add_collateral => '添加保证金成功';

  @override
  String get trade_position_detail_failure_submit_remove_collateral =>
      '移除保证金失败';

  @override
  String get trade_position_detail_success_submit_remove_collateral =>
      '移除保证金成功';

  @override
  String get trade_position_detail_failure_submit_reverse_position => '反向开仓失败';

  @override
  String get trade_position_detail_success_submit_reverse_position => '反向开仓成功';

  @override
  String get trade_position_detail_failure_submit_close_position => '平仓失败';

  @override
  String get trade_position_detail_success_submit_close_position => '平仓成功';

  @override
  String get trade_position_detail_failure_submit_limit_close => '限价平仓提交失败';

  @override
  String get trade_position_detail_success_submit_limit_close => '限价平仓提交成功';

  @override
  String get trade_limit_close_position => '限价平仓';

  @override
  String get trade_adjust_leverage_max => '最大';

  @override
  String get trade_position_detail => '仓位详情';

  @override
  String get trade_position_detail_status => '状态';

  @override
  String get trade_position_detail_closed => '已平仓';

  @override
  String get trade_position_detail_i_know => '我知道了';

  @override
  String get trade_open_order_confirm => '开仓确认';

  @override
  String get trade_open_order_confirm_dont_show_again => '不再显示';

  @override
  String get trade_close_order_confirm => '平仓确认';

  @override
  String get trade_close_order_confirm_dont_show_again => '不再显示';

  @override
  String get trade_confirm => '确认';

  @override
  String get trade_close_order_confirm_failure_fetch_position => '获取仓位信息失败';

  @override
  String get trade_close_order_confirm_close_price => '平仓价格';

  @override
  String get trade_close_order_confirm_pnl => '预估盈亏(USDT)';

  @override
  String get trade_close_order_confirm_failure_submit_close_order => '平仓失败';

  @override
  String get trade_close_order_confirm_success_submit_close_order => '平仓成功';

  @override
  String get quick_survey_title => 'IGNIX 问卷奖励';

  @override
  String get quick_survey_info => '完成IGINX 问卷查，即可获得50 USDT体验金作为奖励';

  @override
  String get quick_survey_join_now => '立即参与';

  @override
  String get quick_survey => '问卷';

  @override
  String get quick_survey_questions => '问题';

  @override
  String get quick_survey_q1 => '问题1：您是如何了解到IGINX的？';

  @override
  String get quick_survey_og_nft => 'OG俱乐部/NFT社区';

  @override
  String get quick_survey_x_kol => 'X/KOL分享';

  @override
  String get quick_survey_search_engine => '搜索引擎';

  @override
  String get quick_survey_others => '其他';

  @override
  String get quick_survey_short_answer => '简短回答（可选）';

  @override
  String get quick_survey_q2 => '问题2：您使用IGINX  网页版还是App版更多？';

  @override
  String get quick_survey_web => '网站';

  @override
  String get quick_survey_app => '手机应用';

  @override
  String get quick_survey_q3 => '问题3：您有任何改进建议吗？';

  @override
  String get quick_survey_detailed_answer => '最多可输入200字';

  @override
  String get quick_survey_submit => '提交';

  @override
  String get quick_survey_congrats => '恭喜';

  @override
  String get quick_survey_congrats_info => '恭喜！您已完成快IGINX 问卷。50 USDT体验金已计入您的账户';

  @override
  String get trade_failure_position_mode_no_switch_with_cross_position_type =>
      '原子交易仅支持逐仓模式';

  @override
  String get trade_failure_position_type_no_switch_with_atomic_position_mode =>
      '原子交易仅支持逐仓模式';

  @override
  String get trade_active_position_pnl => '盈亏';

  @override
  String get trade_active_position_roi => '收益率%';

  @override
  String get trade_active_position_size => '数量';

  @override
  String get trade_active_position_collateral => '保证金';

  @override
  String get trade_active_position_position_mmr => '维持保证金率';

  @override
  String get trade_active_position_entry_price => '开仓价格';

  @override
  String get trade_active_position_index_price => '指数价格';

  @override
  String get trade_active_position_liq_price => '强平价格';

  @override
  String get trade_active_position_adjust_collateral => '调整保证金';

  @override
  String get trade_active_position_tpsl => '止盈/止损';

  @override
  String get trade_active_position_limit_close => '限价平仓';

  @override
  String get trade_active_position_market_close => '市价平仓';

  @override
  String get trade_active_position_reverse => '反向开仓';

  @override
  String get trade_active_position_market_close_hint => '自定义';

  @override
  String get trade_open_order_type => '类型';

  @override
  String get trade_open_order_direction => '方向';

  @override
  String get trade_open_order_size => '数量';

  @override
  String get trade_open_order_collateral => '保证金';

  @override
  String get trade_open_order_ask_price => '价格';

  @override
  String get trade_open_order_tpsl => '止盈/止损';

  @override
  String get trade_open_order_cancel => '取消';

  @override
  String get trade_open_order_adjust_price => '调整价格';

  @override
  String get trade_open_order_failure_update_tp_sl => '止盈/止损更新失败';

  @override
  String get trade_open_order_success_update_tp_sl => '止盈/止损更新成功';

  @override
  String get trade_pro => '专业版';

  @override
  String get trade_matket_price => '市价';

  @override
  String get trade_limit_price => '限价';

  @override
  String trade_collateral_amount(String amount) {
    return '数量: $amount';
  }

  @override
  String get trade_collateral_amount_max => '最大';

  @override
  String get trade_settings_fee_mode => '费用模式';

  @override
  String get trade_settings_margin_mode => '保证金模式';

  @override
  String get trade_settings_position_mode => '持仓模式';

  @override
  String get trade_settings_collateral_type => '保证金类型';

  @override
  String get trade_settings_collateral_avl => '可用保证金:';

  @override
  String get trade_settings_collateral_value => '保证金价值:';

  @override
  String get trade_settings_orders_confirm => '订单确认';

  @override
  String get trade_update_open_order_adjust_price => '调整价格';

  @override
  String get trade_open_order_failure_update_adjust_price => '调整价格更新失败';

  @override
  String get trade_open_order_success_update_adjust_price => '调整价格更新成功';

  @override
  String get trade_update_open_order_adjust_price_tips => '请输入新的开仓价格';

  @override
  String get trade_open_order_type_position_size_simple => '数量';

  @override
  String get trade_open_order_type_collateral_simple => '保证金';

  @override
  String get keyboard_toolbar_done => '完成';

  @override
  String trade_success_update_trade_fill(
      String pnl, String currency, String saved) {
    return '平仓 PNL $pnl $currency\n节省手续费 $saved USDT.';
  }

  @override
  String get trade_adjust_leverage_use_auto_switch_to_max_leverage =>
      '自动切换最大杠杆';

  @override
  String get trade_adjust_leverage_use_auto_switch_to_max_leverage_tips =>
      '启用后，当该交易对的最大允许杠杆发生变化时，系统会自动为您切换至新的最大杠杆。';

  @override
  String trade_no_use_auto_switch_to_new_max_leverage_when_max_leverage_change(
      String symbol, String oldMaxLeverage, String newMaxLeverage) {
    return '$symbol 最大支持杠杆由 ${oldMaxLeverage}x 调整为 ${newMaxLeverage}x';
  }

  @override
  String trade_use_auto_switch_to_new_max_leverage_when_max_leverage_change(
      String symbol, String oldMaxLeverage, String newMaxLeverage) {
    return '$symbol 最大支持杠杆由 ${oldMaxLeverage}x 调整为 ${newMaxLeverage}x，且杠杆已为您自动切换至 ${newMaxLeverage}x';
  }

  @override
  String get trade_adjust_leverage_max_leverage_change_alert => '最大支持杠杆变化提醒';

  @override
  String get trade_adjust_leverage_max_leverage_change_alert_tips =>
      '开启后，当交易对的最大支持杠杆发生变化时，系统将向您发送提醒。';

  @override
  String get trade_update_position_tpsl_position_size_available => '可用：';

  @override
  String get trade_update_position_tpsl_position_size_position_size_amount =>
      '数量';

  @override
  String get trade_settings_dialog_tips_ok => 'OK';

  @override
  String get trade_settings_fee_mode_tips_profit_share_title_1 => '利润分成';

  @override
  String get trade_settings_fee_mode_tips_profit_share_title_2 => '推荐';

  @override
  String get trade_settings_fee_mode_tips_profit_share_desc =>
      '平仓后，您的部分利润（如有）将被保留。';

  @override
  String get trade_settings_fee_mode_tips_flat_fee_title => '固定费用';

  @override
  String get trade_settings_fee_mode_tips_flat_fee_desc =>
      '交易费在开仓时按一定费率预先收取，涵盖开仓费和平仓费。';

  @override
  String get trade_settings_margin_mode_cross_title => '全仓模式';

  @override
  String get trade_settings_margin_mode_cross_desc => '所有交易对共享同一账户保证金，风险共担。';

  @override
  String get trade_settings_margin_mode_isolated_title => '逐仓模式';

  @override
  String get trade_settings_margin_mode_isolated_desc =>
      '每个交易对拥有独立的保证金账户，风险隔离。';

  @override
  String get trade_settings_position_mode_one_way_title => '单向模式';

  @override
  String get trade_settings_position_mode_one_way_desc =>
      '在单向模式下，同一交易对只能持有单个方向的仓位。';

  @override
  String get trade_settings_position_mode_hedge_title => '对冲模式';

  @override
  String get trade_settings_position_mode_hedge_desc =>
      '在对冲模式下，同一交易对可以同时持有多空两个方向的仓位。';

  @override
  String get trade_settings_position_mode_atomic_title => '原子模式';

  @override
  String get trade_settings_position_mode_atomic_desc =>
      '原子模式下每笔开仓下单都会形成一个独立仓位';

  @override
  String get trade_collateral_selector_coin_name => '币种名称';

  @override
  String get trade_collateral_selector_amount_usd_value => '数量 / 价值';

  @override
  String get trade_collateral_selector_vouchers_tip_title => 'USDT (代金券)';

  @override
  String get trade_collateral_selector_vouchers_tip_desc =>
      '盈利结算为 USDT，可直接提现；亏损会减少代金券余额，但不会一次性销毁，直到代金券用完为止。代金券本身不可提现。';

  @override
  String get trade_collateral_selector_trial_bonus_tip_title => 'USDT (体验金)';

  @override
  String get trade_collateral_selector_trial_bonus_tip_desc =>
      '盈利结算为 USDT，可直接提现；平仓时已使用的体验金将被销毁。体验金本身不可提现。';

  @override
  String get trade_collateral_selector_dialog_tips_ok => 'OK';

  @override
  String get settings_network_line_switch_reminder => '网络线路切换提醒';

  @override
  String get network_latency_switch_reminder => '不再显示';

  @override
  String get trade_failure_leverage_need_enter => '需输入杠杆';

  @override
  String
      trade_failure_open_long_order_take_profit_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return '做多止盈应高于$value';
  }

  @override
  String
      trade_failure_open_short_order_take_profit_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return '做空止盈应低于$value';
  }

  @override
  String
      trade_failure_open_long_order_stop_loss_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return '做多止损应低于$value';
  }

  @override
  String
      trade_failure_open_short_order_stop_loss_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return '做空止损应高于$value';
  }

  @override
  String
      get trade_failure_open_long_order_take_profit_limit_with_pnl_mode_flat_fee_mode =>
          '做多止盈应高于 0';

  @override
  String
      get trade_failure_open_short_order_take_profit_limit_with_pnl_mode_flat_fee_mode =>
          '做空止盈应低于 0';

  @override
  String
      get trade_failure_open_long_order_stop_loss_limit_with_pnl_mode_flat_fee_mode =>
          '做多止损应低于 0';

  @override
  String
      get trade_failure_open_short_order_stop_loss_limit_with_pnl_mode_flat_fee_mode =>
          '做空止损应高于 0';

  @override
  String
      get trade_failure_open_long_order_take_profit_limit_with_price_mode_profit_share_mode =>
          '做多止盈价格应高于订单价格的 0.1%';

  @override
  String
      get trade_failure_open_short_order_take_profit_limit_with_price_mode_profit_share_mode =>
          '做空止盈价格应低于订单价格的 0.1%';

  @override
  String
      get trade_failure_open_long_order_stop_loss_limit_with_price_mode_profit_share_mode =>
          '做多止损价格应低于订单价格的 0.1%';

  @override
  String
      get trade_failure_open_short_order_stop_loss_limit_with_price_mode_profit_share_mode =>
          '做空止损价格应高于订单价格的 0.1%';

  @override
  String
      get trade_failure_open_long_order_take_profit_limit_with_price_mode_flat_fee_mode =>
          '做多止盈价格应高于订单价格';

  @override
  String
      get trade_failure_open_short_order_take_profit_limit_with_price_mode_flat_fee_mode =>
          '做空止盈价格应低于订单价格';

  @override
  String
      get trade_failure_open_long_order_stop_loss_limit_with_price_mode_flat_fee_mode =>
          '做多止损价格应低于订单价格';

  @override
  String
      get trade_failure_open_short_order_stop_loss_limit_with_price_mode_flat_fee_mode =>
          '做空止损价格应高于订单价格';

  @override
  String
      trade_failure_exists_long_order_take_profit_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return '做多止盈应高于$value';
  }

  @override
  String
      trade_failure_exists_short_order_take_profit_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return '做空止盈应低于$value';
  }

  @override
  String
      trade_failure_exists_long_order_stop_loss_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return '做多止损应低于$value';
  }

  @override
  String
      trade_failure_exists_short_order_stop_loss_limit_with_pnl_mode_profit_share_mode(
          String value) {
    return '做空止损应高于$value';
  }

  @override
  String
      get trade_failure_exists_long_order_take_profit_limit_with_pnl_mode_flat_fee_mode =>
          '做多止盈应高于 0';

  @override
  String
      get trade_failure_exists_short_order_take_profit_limit_with_pnl_mode_flat_fee_mode =>
          '做空止盈应低于 0';

  @override
  String
      get trade_failure_exists_long_order_stop_loss_limit_with_pnl_mode_flat_fee_mode =>
          '做多止损应低于 0';

  @override
  String
      get trade_failure_exists_short_order_stop_loss_limit_with_pnl_mode_flat_fee_mode =>
          '做空止损应高于 0';

  @override
  String
      get trade_failure_exists_long_order_take_profit_limit_with_price_mode_profit_share_mode =>
          '做多止盈价格应高于当前价格的 0.1%';

  @override
  String
      get trade_failure_exists_short_order_take_profit_limit_with_price_mode_profit_share_mode =>
          '做空止盈价格应低于当前价格的 0.1%';

  @override
  String
      get trade_failure_exists_long_order_stop_loss_limit_with_price_mode_profit_share_mode =>
          '做多止损价格应低于当前价格';

  @override
  String
      get trade_failure_exists_short_order_stop_loss_limit_with_price_mode_profit_share_mode =>
          '做空止损价格应高于当前价格';

  @override
  String
      get trade_failure_exists_long_order_take_profit_limit_with_price_mode_flat_fee_mode =>
          '做多止盈价格应高于当前价格';

  @override
  String
      get trade_failure_exists_short_order_take_profit_limit_with_price_mode_flat_fee_mode =>
          '做空止盈价格应低于当前价格';

  @override
  String
      get trade_failure_exists_long_order_stop_loss_limit_with_price_mode_flat_fee_mode =>
          '做多止损价格应低于当前价格';

  @override
  String
      get trade_failure_exists_short_order_stop_loss_limit_with_price_mode_flat_fee_mode =>
          '做空止损价格应高于当前价格';

  @override
  String get trade_active_position_position_mmr_infomation_title => '维持保证金率';

  @override
  String get trade_active_position_position_mmr_infomation_desc =>
      '维持保证金率可衡量合约仓位的风险情况;维持保证金率越低，仓位风险越大；当维持保证金率≤100%时，会触发强减或强平。';

  @override
  String get trade_active_position_position_mmr_infomation_ok => 'OK';

  @override
  String get trade_reverse_order_confirm => '反向开仓确认';

  @override
  String get trade_reverse_order_confirm_failure_fetch_position => '获取仓位信息失败';

  @override
  String get trade_reverse_order_confirm_failure_submit_reverse_order =>
      '反向开仓失败';

  @override
  String get trade_reverse_order_confirm_success_submit_reverse_order =>
      '反向开仓成功';

  @override
  String get trade_close_reverse_confirm_price => '价格';

  @override
  String get trade_order_mode_liquidation => '爆仓';

  @override
  String get trade_transaction_history_pnl_liquidation =>
      '当仓位触发爆仓时，系统将对该仓位进行清算，扣除清算费用后，剩余的保证金余额将全部划入资金池。';

  @override
  String get trade_transaction_history_pnl_liquidation_ok => 'OK';

  @override
  String get modify_order_stop_loss_price_dialog_title => '止损价格设置提醒';

  @override
  String modify_long_order_stop_loss_price_dialog_desc(
      String liquidationPrice) {
    return '您当前设置的止损触发价小于或等于预估强平价($liquidationPrice)，可能导致止损触发前被强平，建议重新调整止损触发价。';
  }

  @override
  String modify_short_order_stop_loss_price_dialog_desc(
      String liquidationPrice) {
    return '您当前设置的止损触发价大于或等于预估强平价($liquidationPrice)，可能导致止损触发前被强平，建议重新调整止损触发价。';
  }

  @override
  String get modify_order_stop_loss_price_dialog_modify_order => '修改订单';

  @override
  String get modify_order_stop_loss_price_dialog_process => '继续下单';

  @override
  String get disable_profit_share_for_coin => '该交易对不支持盈利分成模式，请切换至固定费率模式';

  @override
  String get trade_trade => '交易';

  @override
  String get trade_leverage_settings => '杠杆设置';

  @override
  String get trade_order_settings => '订单设置';

  @override
  String get record_position_history => '仓位历史';

  @override
  String get trade_position_history_status => '状态: ';

  @override
  String get trade_position_history_type_open => '开仓';

  @override
  String get trade_position_history_type_close => '平仓';

  @override
  String get trade_position_history_type_liquidation => '爆仓';

  @override
  String get position_history_realized_pnl => '已实现盈亏';

  @override
  String get position_history_avg_enter_price => '平均开仓价格';

  @override
  String get position_history_max_open_interest => '最大持仓数量';

  @override
  String get position_history_realized_roi => '已实现收益率%';

  @override
  String get position_history_avg_close_price => '平均平仓价格';

  @override
  String get position_history_close_volume => '平仓数量';

  @override
  String get position_history_open_time => '开仓时间:';

  @override
  String get position_history_close_time => '平仓时间:';

  @override
  String get trade_position_share_username => '用户名';

  @override
  String get trade_position_share_collateral_type => '保证金类型';

  @override
  String get trade_position_share_roe => '收益率%';

  @override
  String get trade_share_position_trade_with_0_fees_on_surf_1 => '在 IGNIX 上享受';

  @override
  String get trade_share_position_trade_with_0_fees_on_surf_2 => '0手续费';

  @override
  String get trade_share_position_trade_with_0_fees_on_surf_3 => '交易！';

  @override
  String get trade_position_history_realized_pnl_popup_title => '已实现盈亏详情';

  @override
  String get trade_select_collateral => '选择保证金';

  @override
  String get trade_adjust_leverage_tips => '高杠杆下极易爆仓，请妥善控制交易风险。';

  @override
  String get trade_empty_active_position => '没有已开仓位';

  @override
  String get trade_empty_open_order => '没有挂单';

  @override
  String get trade_kline_candlestick_style_settings => 'K线风格设置';

  @override
  String get trade_kline_candlestick_style_classic => '经典色';

  @override
  String get trade_kline_candlestick_style_surf => 'IGNIX 主题色';
}
