import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/user/entities/rebate_info_item.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/widgets/tip_widget.dart';
import 'package:ignix/ui/common/widgets/title_widget.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/settings/bloc/account_state.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'bloc/referrals_bloc.dart';
import 'bloc/referrals_event.dart';
import 'bloc/referrals_state.dart';
import 'widget/center_widget.dart';
import 'widget/footer_widget.dart';
import 'widget/header_widget.dart';

class ReferralsScreen extends StatefulWidget {
  const ReferralsScreen({super.key});

  @override
  State<StatefulWidget> createState() => _ReferralsScreenState();
}

class _ReferralsScreenState extends State<ReferralsScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ReferralsBloc>(),
      child: BlocListener<NetworkLineBloc, NetworkLineState>(
        listener: (context, state) {
          context.read<ReferralsBloc>().add(ReferralsEvent.initial());
          context.read<ReferralsBloc>().add(ReferralsEvent.getInviteeList());
          context.read<ReferralsBloc>().add(ReferralsEvent.getRebateHistory());
        },
        listenWhen: (previous, current) {
          return previous.index != current.index;
        },
        child: BlocSelector<AccountBloc, AccountState, bool>(
          selector: (state) => state.isLogin,
          builder: (context, isLogin) {
            return isLogin
                ? BlocSelector<ReferralsBloc, ReferralsState, RebateInfoItem>(
                    selector: (state) => state.rebateInfo,
                    builder: (context, rebateInfo) {
                      return Scaffold(
                        body: SafeArea(
                          child: UiSize.screenPaddingHorizontalAndTop(NestedScrollView(
                            physics: ClampingScrollPhysics(),
                            headerSliverBuilder: (context, innerScrolled) => [
                              SliverToBoxAdapter(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    TitleWidget(title: context.text.referrals),
                                    HeaderWidget(),
                                    UiSizeBox.gapVertical(16.w),
                                    (rebateInfo.rebateAgent0 ?? false) == false
                                        ? CenterWidget()
                                        : TipWidget(
                                            tip: context.text.referrals_info_1,
                                            info: context.text.referrals_info_2,
                                            onTap: () => context
                                                .read<ReferralsBloc>()
                                                .add(ReferralsEvent.openReferralsManagementDashboardWeb()),
                                          ),
                                  ],
                                ),
                              ),
                            ],
                            body: Column(
                              children: [
                                if ((rebateInfo.rebateAgent0 ?? false) == false) Expanded(child: FooterWidget()),
                              ],
                            ),
                          )),
                        ),
                      );
                    },
                  )
                : SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
