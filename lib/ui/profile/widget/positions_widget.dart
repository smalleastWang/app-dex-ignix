import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/ui/common/shared/ui_data_table.dart';
import 'package:iginx/ui/profile/bloc/profile_bloc.dart';
import 'package:iginx/ui/profile/bloc/profile_event.dart';
import 'package:iginx/ui/profile/bloc/profile_state.dart';
import 'package:iginx/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:iginx/ui/settings_network_line/bloc/network_line_state.dart';
import 'package:iginx/ui/trade/bloc/innovation/innovation_bloc.dart';
import 'package:iginx/ui/trade/bloc/innovation/innovation_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PositionsWidget extends StatefulWidget {
  const PositionsWidget({super.key});

  @override
  State<StatefulWidget> createState() {
    return _PositionsWidget();
  }
}

class _PositionsWidget extends State<PositionsWidget> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return BlocListener<NetworkLineBloc, NetworkLineState>(
      listener: (context, state) {
        context.read<ProfileBloc>().add(ProfileEvent.reloadAccountPositions());
      },
      listenWhen: (previous, current) {
        return previous.index != current.index;
      },
      child: RefreshIndicator(
        onRefresh: () async {
          context.read<ProfileBloc>().add(ProfileEvent.reloadAccountPositions());
        },
        child: BlocSelector<ProfileBloc, ProfileState, List<PositionItemWrap>>(
          selector: (state) => state.positionsList,
          builder: (context, rows) {
            return UiDataTable.dataTable2(
                context,
                [
                  context.text.profile_symbol,
                  "${context.text.profile_size}/${context.text.profile_collateral}",
                  "${context.text.profile_pnl}/${context.text.profile_roi}",
                ],
                rows,
                widths: [
                  context.show3Width + 30.w,
                  context.show3Width - 15.w,
                  context.show3Width - 15.w,
                ], onRowTap: (row, data) {
              context.read<InnovationBloc>().add(
                    InnovationEvent.initialize(
                      pairId: data?.position.pairId ?? "",
                      context: context,
                    ),
                  );
            });
          },
        ),
      ),
    );
  }
}
