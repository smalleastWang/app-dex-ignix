import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/shared/ui_list_item.dart';
import 'package:iginx/ui/common/shared/ui_size.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsSupportScreen extends StatefulWidget {
  const SettingsSupportScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsSupportScreenState();
}

class _SettingsSupportScreenState extends State<SettingsSupportScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Assets.images_icons_ic_back
              .svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
          onPressed: () => context.pop(),
        ),
        title: Text(context.text.settings_support),
        centerTitle: true,
      ),
      body: SafeArea(
        child: _bulidContent(context),
      ),
    );
  }

  Widget _bulidContent(BuildContext context) {
    return UiSize.screenPaddingHorizontalAndTop(
      SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UiListItem.listItem(
              context,
              leading: Assets.images_icons_ic_setting_support_telegramsvg,
              title: context.text.settings_support_telegram,
              onTap: () => _launchAppOrWeb(
                appDeepLink: 'tg://resolve?domain=surfv2', // TG客户端深度链接
                webUrl: 'https://t.me/surfv2', // TG网页版
                errorMessage: context.text.settings_support_open_error(context.text.settings_support_telegram),
              ),
            ),
            UiListItem.listItem(
              context,
              leading: Assets.images_icons_ic_setting_support_x,
              title: context.text.settings_support_x,
              onTap: () => _launchAppOrWeb(
                appDeepLink: 'twitter://user?screen_name=surf_protocol', // X客户端深度链接
                webUrl: 'https://x.com/surf_protocol', // X网页版
                errorMessage: context.text.settings_support_open_error(context.text.settings_support_x),
              ),
            ),
            UiListItem.listItem(
              context,
              leading: Assets.images_icons_ic_setting_support_docs,
              title: context.text.settings_support_docs,
              onTap: () => _launchAppOrWeb(
                appDeepLink: 'surfapp://docs', // 假设的App自定义协议
                webUrl: 'https://surf-exchange.gitbook.io/v2-docs',
                errorMessage: context.text.settings_support_open_error(context.text.settings_support_docs),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _launchAppOrWeb({
    required String appDeepLink,
    required String webUrl,
    String? errorMessage,
  }) async {
    try {
      final uri = Uri.parse(appDeepLink);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      } else {
        await launchUrl(Uri.parse(webUrl));
      }
    } catch (e) {
      await launchUrl(Uri.parse(webUrl));
    }
  }
}
