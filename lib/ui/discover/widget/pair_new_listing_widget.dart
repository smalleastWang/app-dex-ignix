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
import 'package:go_router/go_router.dart';

class PairNewListingWidget extends StatefulWidget {
  final bool? isSheet;

  const PairNewListingWidget({super.key, this.isSheet = false});

  @override
  State<StatefulWidget> createState() => _PairNewListingState();
}

class _PairNewListingState extends State<PairNewListingWidget> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<DiscoverBloc>().add(DiscoverEvent.reloadNewListings());
      },
      child: BlocSelector<DiscoverBloc, DiscoverState, bool>(
        selector: (state) => state.hasLoadingNewListings,
        builder: (context, hasLoadingNewListings) {
          return hasLoadingNewListings
              ? UiLoadingWidget(isFont: true)
              : BlocSelector<DiscoverBloc, DiscoverState, List<PairListItem>>(
                  selector: (state) => state.newListings,
                  builder: (context, rows) {
                    return UiDataTable.dataTable2(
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
