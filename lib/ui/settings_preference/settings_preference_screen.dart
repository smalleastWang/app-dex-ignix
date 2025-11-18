import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_list_item.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/themes/theme/theme_bloc.dart';
import 'package:ignix/ui/common/themes/theme/theme_state.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:ignix/ui/settings_preference/bloc/language/language_bloc.dart';
import 'package:ignix/ui/settings_preference/bloc/language/language_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SettingsPreferenceScreen extends StatefulWidget {
  const SettingsPreferenceScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsPreferenceScreenState();
}

class _SettingsPreferenceScreenState extends State<SettingsPreferenceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Assets.images_icons_ic_back
              .svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
          onPressed: () => context.pop(),
        ),
        title: Text(context.text.settings_preference),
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
            BlocSelector<LanguageBloc, LanguageState, String>(
              selector: (state) => state.languageCode,
              builder: (context, value) {
                return UiListItem.listItem(
                  context,
                  leading: Assets.images_icons_ic_setting_preferences_language,
                  title: context.text.settings_preferences_language,
                  trailing: value == "zh"
                      ? context.text.settings_preferences_language_zh
                      : value == "tl"
                          ? context.text.settings_preferences_language_tl
                          : context.text.settings_preferences_language_en,
                  onTap: () => SettingsPreferenceLanguageScreenRoute().push(context),
                );
              },
            ),
            BlocSelector<ThemeBloc, ThemeState, ThemeMode>(
              selector: (state) => state.themeMode,
              builder: (context, value) {
                return UiListItem.listItem(
                  context,
                  leading: Assets.images_icons_ic_setting_preferences_appearance,
                  title: context.text.settings_preferences_appearance,
                  trailing: value.name == "light"
                      ? context.text.settings_preferences_appearance_light
                      : value.name == "dark"
                          ? context.text.settings_preferences_appearance_dark
                          : context.text.settings_preferences_appearance_system,
                  onTap: () => SettingsPreferenceAppearanceScreenRoute().push(context),
                );
              },
            ),
            // BlocSelector<ColorPreferenceBloc, ColorPreferenceState, KLineColorModel>(
            //   selector: (state) => state.color,
            //   builder: (context, value) {
            //     return UiListItem.listItem(
            //       context,
            //       leading: Assets.images_icons_ic_setting_preferences_color_preference,
            //       title: context.text.settings_preferences_color_preference,
            //       trailing: value == KLineColorModel.greenUp
            //           ? context.text.settings_preferences_color_preference_green_up
            //           : context.text.settings_preferences_color_preference_green_down,
            //       onTap: () => SettingsPreferenceColorPreferenceScreenRoute().push(context),
            //     );
            //   },
            // ),
          ],
        ),
      ),
    );
  }
}
