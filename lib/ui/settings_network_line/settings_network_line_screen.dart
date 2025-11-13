import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/bloc/network_latency/network_latency_bloc.dart';
import 'package:iginx/ui/common/bloc/network_latency/network_latency_event.dart';
import 'package:iginx/ui/common/bloc/network_latency/network_latency_state.dart';
import 'package:iginx/ui/common/shared/ui_list_item.dart';
import 'package:iginx/ui/common/shared/ui_size.dart';
import 'package:iginx/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:iginx/ui/settings_network_line/bloc/network_line_event.dart';
import 'package:iginx/ui/settings_network_line/bloc/network_line_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SettingsNetworkLineScreen extends StatefulWidget {
  const SettingsNetworkLineScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SettingsNetworkLineScreenState();
}

class _SettingsNetworkLineScreenState extends State<SettingsNetworkLineScreen> {
  @override
  void initState() {
    context.read<NetworkLineBloc>().add(NetworkLineEvent.initial());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Assets.images_icons_ic_back
              .svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
          onPressed: () => context.pop(),
        ),
        title: Text(context.text.settings_network_line),
        centerTitle: true,
      ),
      body: SafeArea(
        child: _bulidContent(context),
      ),
    );
  }

  Widget _bulidContent(BuildContext context) {
    return BlocBuilder<NetworkLineBloc, NetworkLineState>(
      builder: (context, state) {
        return UiSize.screenPaddingHorizontalAndTop(
          SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ...state.list.asMap().entries.map(
                  (item) {
                    return UiListItem.listItem(
                      context,
                      title: context.text.settings_network_line_num(item.key + 1),
                      trailing: state.delayList[item.key],
                      trailingSvg: item.value == state.url ? Assets.images_icons_ic_selected : null,
                      isTrailingSvg: true,
                      onTap: () =>
                          context.read<NetworkLineBloc>().add(NetworkLineEvent.setNetworkLine(url: item.value)),
                    );
                  },
                ),
                BlocBuilder<NetworkLatencyBloc, NetworkLatencyState>(
                  builder: (context, state) {
                    return UiListItem.listItem(
                      context,
                      title: context.text.settings_network_line_switch_reminder,
                      trailingSvg:
                          state.switchReminder ? Assets.images_icons_ic_switch_on : Assets.images_icons_ic_switch_off,
                      isTrailingSvg: true,
                      onTap: () => context.read<NetworkLatencyBloc>().add(NetworkLatencyEvent.toggleSwitchReminder()),
                      hiddenLine: true,
                    );
                  },
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
