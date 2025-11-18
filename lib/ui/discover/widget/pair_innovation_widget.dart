import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/pool/entities/pair_list_item.dart';
import 'package:ignix/ui/common/shared/ui_data_table.dart';
import 'package:ignix/ui/common/shared/ui_loading.dart';
import 'package:ignix/ui/discover/bloc/discover/discover_bloc.dart';
import 'package:ignix/ui/discover/bloc/discover/discover_event.dart';
import 'package:ignix/ui/discover/bloc/discover/discover_state.dart';
import 'package:ignix/ui/trade/bloc/innovation/innovation_bloc.dart';
import 'package:ignix/ui/trade/bloc/innovation/innovation_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PairInnovationWidget extends StatefulWidget {
  final bool? isSheet;

  const PairInnovationWidget({super.key, this.isSheet = false});

  @override
  State<StatefulWidget> createState() => _PairInnovationState();
}

class _PairInnovationState extends State<PairInnovationWidget> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<DiscoverBloc>().add(DiscoverEvent.reloadInnovations());
      },
      child: BlocSelector<DiscoverBloc, DiscoverState, bool>(
        selector: (state) => state.hasLoadingInnovations,
        builder: (context, hasLoadingInnovations) {
          return BlocSelector<DiscoverBloc, DiscoverState, List<PairListItem>>(
            selector: (state) => state.innovations,
            builder: (context, rows) {
              return hasLoadingInnovations
                  ? UiLoadingWidget(isFont: true)
                  : UiDataTable.dataTable2(
                      context,
                      [
                        "${context.text.discover_pairs} / ${context.text.discover_pairs_24h_volume}",
                        context.text.discover_pairs_price,
                        "${context.text.discover_pairs_24h_change}%",
                      ],
                      widths: [
                        context.show3Width + 30.w,
                        context.show3Width + 5.w,
                        context.show3Width - 35.w,
                      ],
                      titleAlignment: [
                        Alignment.centerLeft,
                        Alignment.centerRight,
                        Alignment.centerRight,
                      ],
                      rows,
                      onRowTap: (row, data) {
                        context.read<InnovationBloc>().add(InnovationEvent.initialize(
                              pairId: data?.pairId ?? "",
                              context: context,
                              isSheet: widget.isSheet,
                            ));
                      },
                    );
            },
          );
        },
      ),
    );
  }
}
