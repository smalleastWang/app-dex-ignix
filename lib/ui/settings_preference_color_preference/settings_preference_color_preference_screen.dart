import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/settings/entities/k_line_color_model.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_list_item.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/settings_preference/bloc/color_preference/color_preference_bloc.dart';
import 'package:ignix/ui/settings_preference/bloc/color_preference/color_preference_event.dart';
import 'package:ignix/ui/settings_preference/bloc/color_preference/color_preference_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SettingsPreferenceColorPreferenceScreen extends StatefulWidget {
  const SettingsPreferenceColorPreferenceScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsPreferenceColorPreferenceScreenState();
}

class _SettingsPreferenceColorPreferenceScreenState extends State<SettingsPreferenceColorPreferenceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon:  Assets.images_icons_ic_back.svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
          onPressed: () => context.pop(),
        ),
        title: Text(context.text.settings_preferences_color_preference),
        centerTitle: true,
      ),
      body: SafeArea(
        child: _bulidContent(context),
      ),
    );
  }

  Widget _bulidContent(BuildContext context) {
    return BlocBuilder<ColorPreferenceBloc, ColorPreferenceState>(
      builder: (context, state) {
        return UiSize.screenPaddingHorizontalAndTop(
          SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UiListItem.listItem(
                  context,
                  leading: Assets.images_icons_ic_setting_preferences_color_preference_green_up,
                  title: context.text.settings_preferences_color_preference_green_up,
                  trailingSvg: KLineColorModel.greenUp == state.color ? Assets.images_icons_ic_selected : null,
                  onTap: () => context.read<ColorPreferenceBloc>().add(KLineColor(model: KLineColorModel.greenUp)),
                ),
                UiListItem.listItem(
                  context,
                  leading: Assets.images_icons_ic_setting_preferences_color_preference_green_down,
                  title: context.text.settings_preferences_color_preference_green_down,
                  trailingSvg: KLineColorModel.greenDown == state.color ? Assets.images_icons_ic_selected : null,
                  onTap: () => context.read<ColorPreferenceBloc>().add(KLineColor(model: KLineColorModel.greenDown)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
