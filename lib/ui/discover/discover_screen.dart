import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/discover/bloc/discover/discover_bloc.dart';
import 'package:ignix/ui/discover/bloc/discover/discover_event.dart';
import 'package:ignix/ui/discover/bloc/public_trade/public_trade_bloc.dart';
import 'package:ignix/ui/discover/bloc/public_trade/public_trade_event.dart';
import 'package:ignix/ui/discover/widget/pairs_widget.dart';
import 'package:ignix/ui/discover/widget/trading_curve_widget.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/settings/bloc/account_event.dart';
import 'package:ignix/ui/settings/bloc/account_state.dart';
import 'package:ignix/ui/settings_preference/bloc/language/language_bloc.dart';
import 'package:ignix/ui/settings_preference/bloc/language/language_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'widget/adv_widget.dart';
import 'widget/center_widget.dart';
import 'widget/footer_widget.dart';
import 'widget/header_widget.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<DiscoverBloc>(
          create: (context) => getIt<DiscoverBloc>()..add(DiscoverEvent.initialize()),
        ),
        BlocProvider<PublicTradeBloc>(
          create: (context) => getIt<PublicTradeBloc>()..add(PublicTradeEvent.initialize()),
        )
      ],
      child: BlocListener<LanguageBloc, LanguageState>(
        listenWhen: (prev, curr) => curr.languageCode != prev.languageCode,
        listener: (context, state) => context.read<DiscoverBloc>()..add(DiscoverEvent.getNotices()),
        child: Scaffold(
          body: UiSize.screenPaddingHorizontal(
            BlocSelector<AccountBloc, AccountState, bool>(
              selector: (state) => state.futureFlag,
              builder: (context, futureFlag) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    UiSizeBox.gapVertical(58.5.w),
                    Expanded(
                      child: NestedScrollView(
                        physics: ClampingScrollPhysics(),
                        headerSliverBuilder: (context, innerScrolled) => [
                          SliverToBoxAdapter(
                            child: RefreshIndicator(
                              onRefresh: () async {
                                context.read<AccountBloc>().add(AccountEvent.refreshUserAssets());
                              },
                              child: SingleChildScrollView(
                                physics: const AlwaysScrollableScrollPhysics(),
                                child: Column(
                                  children: [
                                    HeaderWidget(),
                                    if (!futureFlag) ...[
                                      UiSizeBox.gapVertical(20.w),
                                      CenterWidget(),
                                    ],
                                    UiSizeBox.gapVertical(16.w),
                                    AdvWidget(),
                                    TradingCurveWidget(),
                                    UiSizeBox.gapVertical(16.w),
                                  ],
                                )
                              )
                            )
                          ),
                        ],
                        body: Column(
                          children: [
                            !futureFlag
                                ? Expanded(child: const FooterWidget())
                                : Expanded(child: const PairsWidget()),
                          ],
                        ),
                      ),
                    )
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
