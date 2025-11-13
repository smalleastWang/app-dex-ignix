import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/shared/ui_list_item.dart';
import 'package:iginx/ui/common/shared/ui_size.dart';
import 'package:iginx/ui/settings_preference/bloc/language/language_bloc.dart';
import 'package:iginx/ui/settings_preference/bloc/language/language_event.dart';
import 'package:iginx/ui/settings_preference/bloc/language/language_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SettingsPreferenceLanguageScreen extends StatefulWidget {
  const SettingsPreferenceLanguageScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsPreferenceLanguageScreenState();
}

class _SettingsPreferenceLanguageScreenState extends State<SettingsPreferenceLanguageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Assets.images_icons_ic_back
              .svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
          onPressed: () => context.pop(),
        ),
        title: Text(context.text.settings_preferences_language),
        centerTitle: true,
      ),
      body: SafeArea(
        child: _bulidContent(context),
      ),
    );
  }

  Widget _bulidContent(BuildContext context) {
    return BlocBuilder<LanguageBloc, LanguageState>(
      builder: (context, state) {
        return UiSize.screenPaddingHorizontalAndTop(
          SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: state.list.map((item) {
                return UiListItem.listItem(
                  context,
                  title: item.languageCode == "zh"
                      ? context.text.settings_preferences_language_zh
                      : item.languageCode == "tl"
                          ? context.text.settings_preferences_language_tl
                          : context.text.settings_preferences_language_en,
                  trailingSvg: item.languageCode == state.languageCode ? Assets.images_icons_ic_selected : null,
                  onTap: () => context.read<LanguageBloc>().add(Language(languageCode: item.languageCode)),
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}
