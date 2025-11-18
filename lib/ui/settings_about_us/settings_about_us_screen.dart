import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/env.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_list_item.dart';
import 'package:ignix/ui/common/shared/ui_loading_dialog.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/themes/theme/theme_bloc.dart';
import 'package:ignix/ui/routes/app_routes.dart';
import 'package:ignix/ui/settings_about_us/bloc/settings_about_us_bloc.dart';
import 'package:ignix/ui/settings_about_us/bloc/settings_about_us_event.dart';
import 'package:ignix/ui/settings_about_us/bloc/settings_about_us_state.dart';
import 'package:ignix/ui/settings_about_us/upload/download_manager.dart';
import 'package:ignix/ui/settings_about_us/upload/settings_update_version.dart';
import 'package:ignix/ui/settings_about_us/upload/update_dialog.dart';
import 'package:ignix/ui/settings_preference/bloc/language/language_bloc.dart';
import 'package:ignix/ui/settings_preference/bloc/language/language_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class SettingsAboutUsScreen extends StatefulWidget {
  const SettingsAboutUsScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsAboutUsScreenState();
}

class _SettingsAboutUsScreenState extends State<SettingsAboutUsScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SettingsAboutUsBloc>(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Assets.images_icons_ic_back
                .svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
            onPressed: () => context.pop(),
          ),
          title: Text(context.text.settings_about_us),
          centerTitle: true,
        ),
        body: SafeArea(
          child: BlocListener<SettingsAboutUsBloc, SettingsAboutUsState>(
            listener: (context, state) {
              if (state.isLoading) {
                UiLoadingDialog.showLoading(context: context);
              } else {
                UiLoadingDialog.disLoading(context: context);

                if (state.failureMessage != null) {
                  toastification.show(
                    context: context,
                    type: ToastificationType.error,
                    style: ToastificationStyle.flatColored,
                    title: Text(state.failureMessage!),
                    alignment: Alignment.topCenter,
                    autoCloseDuration: const Duration(seconds: 4),
                    borderRadius: BorderRadius.circular(12.0),
                  );
                } else if (state.isNew) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => UpdateDialog(
                      versionInfo: state.appInfo,
                      onUpdate: (index) => DownloadManager.downloadAndInstall(context, state.appInfo, index == 1),
                    ),
                  );
                } else {
                  SettingsUpdateVersionSheet.showUpdateVersion(context);
                }
              }
            },
            listenWhen: (previous, current) {
              return previous.isLoading != current.isLoading;
            },
            child: BlocBuilder<SettingsAboutUsBloc, SettingsAboutUsState>(
              builder: (context, state) {
                return Column(
                  children: [
                    UiSizeBox.gapVertical(56.w),
                    _bulidHeader(context, state),
                    UiSizeBox.gapVertical(42.w),
                    _bulidContent(context),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _bulidHeader(BuildContext context, SettingsAboutUsState state) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        context.themeImgStyles.aboutUsLogo.svg(
          width: 69.w,
          fit: BoxFit.fill,
        ),
        UiSizeBox.gapVertical(12.w),
        UiText.text(
          state.oldVersion,
          context.colorScheme.onPrimary,
          12.sp,
          fontWeight: FontWeight.w400,
        ),
      ],
    );
  }

  Widget _bulidContent(BuildContext context) {
    return Expanded(
      child: UiSize.screenPaddingHorizontal(
        SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UiListItem.listItem(
                context,
                title: context.text.settings_about_us_check_update,
                onTap: () {
                  context.read<SettingsAboutUsBloc>().add(SettingsAboutUsEvent.getVersionInfo());
                },
              ),
              BlocBuilder<LanguageBloc, LanguageState>(
                builder: (context, state) {
                  final isDarkBrightness = context.read<ThemeBloc>().state.isDarkBrightness;
                  final url =
                      "${Env.privacyUrl}?l=${state.languageCode}&colorMode=${isDarkBrightness ? "dark" : "light"}";
                  return UiListItem.listItem(
                    context,
                    title: context.text.settings_about_us_terms_of_use,
                    onTap: () => WebviewScreenRoute(uri: Uri.parse(url)).push(context),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
