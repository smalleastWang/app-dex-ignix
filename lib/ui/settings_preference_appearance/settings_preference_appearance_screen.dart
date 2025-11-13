import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/shared/ui_list_item.dart';
import 'package:iginx/ui/common/shared/ui_size.dart';
import 'package:iginx/ui/common/themes/theme/theme_bloc.dart';
import 'package:iginx/ui/common/themes/theme/theme_event.dart';
import 'package:iginx/ui/common/themes/theme/theme_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SettingsPreferenceAppearanceScreen extends StatefulWidget {
  const SettingsPreferenceAppearanceScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsPreferenceAppearanceScreenState();
}

class _SettingsPreferenceAppearanceScreenState extends State<SettingsPreferenceAppearanceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Assets.images_icons_ic_back
              .svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
          onPressed: () => context.pop(),
        ),
        title: Text(context.text.settings_preferences_appearance),
        centerTitle: true,
      ),
      body: SafeArea(
        child: _bulidContent(context),
      ),
    );
  }

  Widget _bulidContent(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return UiSize.screenPaddingHorizontalAndTop(
          SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UiListItem.listItem(
                  context,
                  title: context.text.settings_preferences_appearance_system_mode,
                  trailingSvg: state.themeMode == ThemeMode.system ? Assets.images_icons_ic_selected : null,
                  onTap: () => context.read<ThemeBloc>().add(SetSystemTheme()),
                ),
                UiListItem.listItem(
                  context,
                  title: context.text.settings_preferences_appearance_dark_mode,
                  trailingSvg: state.themeMode == ThemeMode.dark ? Assets.images_icons_ic_selected : null,
                  onTap: () => context.read<ThemeBloc>().add(SetDarkTheme()),
                ),
                UiListItem.listItem(
                  context,
                  title: context.text.settings_preferences_appearance_light_mode,
                  trailingSvg: state.themeMode == ThemeMode.light ? Assets.images_icons_ic_selected : null,
                  onTap: () => context.read<ThemeBloc>().add(SetLightTheme()),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
