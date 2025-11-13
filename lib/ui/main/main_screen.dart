import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/service/decimal_config_service.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/shared/ui_text.dart';
import 'package:iginx/ui/login_with_enter_email/login_with_enter_email_screen.dart';
import 'package:iginx/ui/routes/app_routes.dart';
import 'package:iginx/ui/settings/bloc/account_bloc.dart';
import 'package:iginx/ui/settings/bloc/account_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class MainScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainScreen({required this.navigationShell, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: MediaQuery(
        data: MediaQuery.of(context).removePadding(
          removeLeft: true,
          removeTop: true,
          removeRight: true,
        ),
        child: Container(
          padding: EdgeInsets.only(bottom: 2.5.w),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: context.themeColors.line,
                width: 0.5.w,
              ),
            ),
          ),
          child: Theme(
            data: Theme.of(context).copyWith(splashFactory: InkRipple.splashFactory),
            child: BlocSelector<AccountBloc, AccountState, bool>(
              selector: (state) => state.futureFlag,
              builder: (context, futureFlag) {
                return BottomNavigationBar(
                  type: BottomNavigationBarType.fixed,
                  currentIndex: navigationShell.currentIndex > 2 ? 0 : navigationShell.currentIndex,
                  items: _buildItemsScreen(context, futureFlag),
                  onTap: (index) async {
                    if (index == 0) {
                      MainScreenRoute().go(context);
                      return;
                    }

                    if (index == 2) {
                      if (!context.read<AccountBloc>().state.isLogin) {
                        if (context.mounted) {
                          WelcomeScreenRoute(loginLocation: LoginLocation.inOther).push(context);
                        }
                        return;
                      }
                    }

                    if (index == 1) {
                      getIt<DecimalConfigService>().reloadAllData();
                    }

                    navigationShell.goBranch(index);
                  },
                  showSelectedLabels: false,
                  showUnselectedLabels: false,
                  selectedFontSize: 0,
                  unselectedFontSize: 0,
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  List<BottomNavigationBarItem> _buildItemsScreen(BuildContext context, bool futureFlag) {
    return [
      BottomNavigationBarItem(
        icon: _buildTabItem(context, Assets.images_icons_ic_tab_discover, context.text.main_tab_discover, false),
        activeIcon:
            _buildTabItem(context, Assets.images_icons_ic_tab_selected_discover, context.text.main_tab_discover, true),
        label: '',
      ),
      BottomNavigationBarItem(
        icon: _buildTabItem(context, Assets.images_icons_ic_tab_trade,
            !futureFlag ? context.text.main_tab_trade : context.text.main_tab_market, false),
        activeIcon: _buildTabItem(context, Assets.images_icons_ic_tab_selected_trade,
            !futureFlag ? context.text.main_tab_trade : context.text.main_tab_market, true),
        label: '',
      ),
      if (!futureFlag)
        BottomNavigationBarItem(
          icon: _buildTabItem(context, Assets.images_icons_ic_tab_asset, context.text.main_tab_assets, false),
          activeIcon:
              _buildTabItem(context, Assets.images_icons_ic_tab_selected_asset, context.text.main_tab_assets, true),
          label: '',
        ),
    ];
  }

  Widget _buildTabItem(BuildContext context, SvgGenImage tabIcon, String tabName, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        tabIcon.svg(
          width: 24.w,
          height: 24.w,
          colorFilter: ColorFilter.mode(context.themeColors.icon, BlendMode.srcIn),
        ),
        UiSizeBox.gapVertical(4.w),
        UiText.text(tabName, isActive ? context.colorScheme.onPrimary : context.colorScheme.onSecondary, 10.sp),
      ],
    );
  }
}
