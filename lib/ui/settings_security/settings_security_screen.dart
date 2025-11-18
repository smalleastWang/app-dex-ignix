import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_list_item.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:ignix/ui/settings_security/bloc/settings_security_bloc.dart';
import 'package:ignix/ui/settings_security/bloc/settings_security_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SettingsSecurityScreen extends StatefulWidget {
  const SettingsSecurityScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsSecurityScreenState();
}

class _SettingsSecurityScreenState extends State<SettingsSecurityScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SettingsSecurityBloc>(),
      child: BlocListener<SettingsSecurityBloc, SettingsSecurityState>(
        listener: (context, state) {},
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon:  Assets.images_icons_ic_back.svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
              onPressed: () => context.pop(),
            ),
            title: Text(context.text.settings_security),
            centerTitle: true,
          ),
          body: SafeArea(
            child: _bulidContent(context),
          ),
        ),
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
            UiText.text(
              context.text.settings_security_account_related,
              context.colorScheme.onSecondary,
              12.sp,
              fontWeight: FontWeight.w400,
            ),
            BlocSelector<SettingsSecurityBloc, SettingsSecurityState, List<String>>(
              selector: (state) => state.list,
              builder: (context, value) {
                return UiListItem.listItem(
                  context,
                  leading: Assets.images_icons_ic_setting_security_device,
                  title: context.text.settings_security_logged_in_devices,
                  trailing: "${value.length}",
                  onTap: () => SettingsSecurityAccountRelatedScreenRoute().push(context),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
