import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/campaign/bloc/campaign_event.dart';
import 'package:ignix/ui/common/shared/ui_size.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'bloc/campaign_bloc.dart';
import 'bloc/campaign_state.dart';
import 'widget/center_widget.dart';
import 'widget/footer_widget.dart';
import 'widget/header_widget.dart';

class CampaignScreen extends StatelessWidget {
  const CampaignScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CampaignBloc>(
          create: (context) => getIt<CampaignBloc>()..add(CampaignEvent.initialize()),
        )
      ],
      child: BlocListener<CampaignBloc, CampaignState>(
        listener: (context, state) {},
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon:  Assets.images_icons_ic_back.svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
              onPressed: () => context.pop(),
            ),
            title: Text(context.text.adv_campaign),
          ),
          body: SafeArea(child: UiSize.screenPaddingHorizontal(
              SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    UiSizeBox.gapVertical(16.w),
                    const HeaderWidget(),
                    UiSizeBox.gapVertical(16.w),
                    const CenterWidget(),
                    UiSizeBox.gapVertical(16.w),
                    const FooterWidget(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
