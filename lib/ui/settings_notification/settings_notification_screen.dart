import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/generated/colors.gen.dart';
import 'package:iginx/ui/common/shared/ui_size.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/settings_notification/bloc/settings_notification_bloc.dart';
import 'package:iginx/ui/settings_notification/bloc/settings_notification_event.dart';
import 'package:iginx/ui/settings_notification/bloc/settings_notification_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SettingsNotificationScreen extends StatefulWidget {
  const SettingsNotificationScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsNotificationScreenState();
}

class _SettingsNotificationScreenState extends State<SettingsNotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SettingsNotificationBloc>(),
      child: BlocListener<SettingsNotificationBloc, SettingsNotificationState>(
        listener: (context, state) {},
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon:  Assets.images_icons_ic_back.svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
              onPressed: () => context.pop(),
            ),
            title: Text(context.text.settings_notification_settings),
            centerTitle: true,
          ),
          body: SafeArea(
            child: UiSize.screenPaddingHorizontalAndTop(
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UiText.text(
                    context.text.settings_notification_settings_info,
                    context.colorScheme.onSecondary,
                    12.sp,
                    fontWeight: FontWeight.w400,
                    maxLines: 2,
                    textAlign: TextAlign.start,
                  ),
                  BlocSelector<SettingsNotificationBloc, SettingsNotificationState, bool>(
                    selector: (state) => state.isPositionStatus,
                    builder: (context, value) {
                      return _bulidListTile(
                        context,
                        value: value,
                        title: context.text.settings_notification_settings_position_status,
                        subtitle: context.text.settings_notification_settings_new_listing_info,
                        onChanged: (bool value) {
                          BlocProvider.of<SettingsNotificationBloc>(context)
                              .add(SetPositionStatus(isPositionStatus: value));
                        },
                      );
                    },
                  ),
                  BlocSelector<SettingsNotificationBloc, SettingsNotificationState, bool>(
                    selector: (state) => state.isNewListing,
                    builder: (context, value) {
                      return _bulidListTile(
                        context,
                        value: value,
                        title: context.text.settings_notification_settings_new_listing,
                        subtitle: context.text.settings_notification_settings_new_listing_info,
                        onChanged: (bool value) {
                          BlocProvider.of<SettingsNotificationBloc>(context).add(SetNewListing(isNewListing: value));
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  ListTile _bulidListTile(
    BuildContext context, {
    required bool value,
    required String title,
    required String subtitle,
    ValueChanged<bool>? onChanged,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: UiText.text(
        title,
        ColorName.white,
        14.sp,
        fontWeight: FontWeight.w500,
        textAlign: TextAlign.start,
      ),
      subtitle: UiText.text(
        subtitle,
        context.colorScheme.onSecondary,
        12.sp,
        fontWeight: FontWeight.w400,
        textAlign: TextAlign.start,
      ),
      trailing: CupertinoSwitch(
        value: value,
        inactiveTrackColor: ColorName.main,
        activeTrackColor: ColorName.main,
        inactiveThumbColor: ColorName.white,
        trackOutlineWidth: WidgetStateProperty.resolveWith((states) {
          return 10.0;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          return ColorName.ff121212;
        }),
        onChanged: onChanged,
      ),
    );
  }
}
