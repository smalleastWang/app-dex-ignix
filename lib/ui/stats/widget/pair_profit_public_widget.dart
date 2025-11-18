import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/public/entities/pair_profit_item.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_data_table.dart';
import 'package:ignix/ui/common/shared/ui_loading.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/utils/string_utils.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_state.dart';
import 'package:ignix/ui/stats/bloc/stats_bloc.dart';
import 'package:ignix/ui/stats/bloc/stats_event.dart';
import 'package:ignix/ui/stats/bloc/stats_state.dart';
import 'package:ignix/ui/stats/widget/ui_card_for_stats_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PairProfitPublicWidget extends StatefulWidget {
  const PairProfitPublicWidget({super.key});

  @override
  State<StatefulWidget> createState() {
    return _TopReferrers();
  }
}

class _TopReferrers extends State<PairProfitPublicWidget> with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return BlocListener<NetworkLineBloc, NetworkLineState>(
      listener: (context, state) {
        context.read<StatsBloc>().add(StatsEvent.getPublicPairProfitStats());
      },
      listenWhen: (previous, current) {
        return previous.index != current.index;
      },
      child: Column(
        children: [
          UiSizeBox.gapVertical(16.w),
          Expanded(
            child: RefreshIndicator(
              color: ColorName.main,
              onRefresh: () async {
                context.read<StatsBloc>().add(StatsEvent.getPublicPairProfitStats());
                // await context.read<StatsBloc>().stream.firstWhere((state) => !state.hasLoadingPairsProfitPublic);
              },
              child: BlocSelector<StatsBloc, StatsState, bool>(
                selector: (state) => state.hasLoadingPairsProfitPublic,
                builder: (context, hasLoadingPairsProfitPublic) {
                  return hasLoadingPairsProfitPublic
                      ? UiLoadingWidget(isFont: true)
                      : BlocSelector<StatsBloc, StatsState, List<PairProfitItem>>(
                          selector: (state) => state.pairProfitPublicList,
                          builder: (context, rows) {
                            List<PairProfitItem> list = List.of(rows);
                            list.sort((a, b) => b.totalSize.toDouble.compareTo(a.totalSize.toDouble));
                            return UiDataTable.dataTable2(
                              context,
                              [context.text.stats_pair],
                              list,
                              isHiddenHead: true,
                              rowBuilder: (BuildContext context, _, int row) => UiCardForStatsWidget(item: list[row]),
                            );
                          },
                        );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
