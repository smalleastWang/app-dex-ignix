import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/public/entities/public_trade_item.dart';
import 'package:ignix/ui/common/shared/ui_data_table.dart';
import 'package:ignix/ui/common/shared/ui_data_table_detail.dart';
import 'package:ignix/ui/common/shared/ui_loading.dart';
import 'package:ignix/ui/discover/bloc/public_trade/public_trade_bloc.dart';
import 'package:ignix/ui/discover/bloc/public_trade/public_trade_event.dart';
import 'package:ignix/ui/discover/bloc/public_trade/public_trade_state.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:ignix/ui/settings_network_line/bloc/network_line_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TradeWidget extends StatefulWidget {
  const TradeWidget({super.key});

  @override
  State<TradeWidget> createState() => _TradeWidgetState();
}

class _TradeWidgetState extends State<TradeWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<NetworkLineBloc, NetworkLineState>(
      listener: (context, state) {
        context.read<PublicTradeBloc>().add(PublicTradeEvent.reloadPublicTrade());
      },
      listenWhen: (previous, current) {
        return previous.index != current.index;
      },
      child: RefreshIndicator(
        onRefresh: () async {
          context.read<PublicTradeBloc>().add(PublicTradeEvent.reloadPublicTrade());
        },
        child: BlocSelector<PublicTradeBloc, PublicTradeState, bool>(
          selector: (state) => state.hasLoadingPublicTrades,
          builder: (context, hasLoadingPublicTradesUpdated) {
            return hasLoadingPublicTradesUpdated
                ? UiLoadingWidget(isFont: true)
                : BlocSelector<PublicTradeBloc, PublicTradeState, List<PublicTradeItem>>(
              selector: (state) => state.publicTrades,
              builder: (context, rows) {
                return UiDataTable.dataTable2(
                  context,
                  isHeadTip: 2,
                  [
                    context.text.discover_public_user,
                    context.text.trade_symbol,
                    "${context.text.stats_pnl}\$ / ${context.text.stats_roi}%",
                  ],
                  rows,
                  widths: [
                    context.show4Width * 2 - 42.w,
                    context.show4Width + 17.w,
                    context.show4Width + 25.w,
                  ],
                  onRowTap: (row, data) => UiDataTableDetail.show(
                    context,
                    "${context.text.discover_public_trade} ${context.text.details}",
                    data,
                    row,
                    [
                      context.text.discover_public_user,
                      context.text.discover_public_pair,
                      context.text.discover_public_leverage,
                      context.text.discover_public_size,
                      context.text.discover_public_collateral,
                      context.text.discover_public_entry_price,
                      context.text.discover_public_exit_price,
                      context.text.discover_public_pnl,
                      context.text.discover_public_roe,
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
