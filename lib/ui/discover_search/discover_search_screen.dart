import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/domain/pool/entities/pair_list_item.dart';
import 'package:iginx/ui/common/shared/ui_data_table.dart';
import 'package:iginx/ui/common/shared/ui_size.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/widgets/search_field_widget.dart';
import 'package:iginx/ui/common/widgets/search_history_widget.dart';
import 'package:iginx/ui/trade/bloc/innovation/innovation_bloc.dart';
import 'package:iginx/ui/trade/bloc/innovation/innovation_event.dart';
import 'package:iginx/ui/discover_search/bloc/discover_search_bloc.dart';
import 'package:iginx/ui/discover_search/bloc/discover_search_event.dart';
import 'package:iginx/ui/discover_search/bloc/discover_search_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class DiscoverSearchScreen extends StatefulWidget {
  const DiscoverSearchScreen({super.key});

  @override
  State<DiscoverSearchScreen> createState() => _DiscoverSearchScreenState();
}

class _DiscoverSearchScreenState extends State<DiscoverSearchScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<DiscoverSearchBloc>(
          create: (context) => getIt<DiscoverSearchBloc>(),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(
          leading: SizedBox.shrink(),
          leadingWidth: 0,
          title: Builder(
            builder: (innerContext) => _buildSearchBar(innerContext),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: UiSize.screenPaddingHorizontal(
            BlocSelector<DiscoverSearchBloc, DiscoverSearchState, bool>(
              selector: (state) => state.hasEdit,
              builder: (context, value) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!value) _buildSearchHistory(),
                    UiSizeBox.gapVertical(16.w),
                    Expanded(
                      child: _bulidSearchResults(value),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return SearchFieldWidget(
      controller: _controller,
      hint: context.text.discover_search_pairs,
      onChange: (key) => BlocProvider.of<DiscoverSearchBloc>(context).add(Search(key)),
      onEditingComplete: () {
        FocusScope.of(context).unfocus();
        BlocProvider.of<DiscoverSearchBloc>(context).add(DiscoverSearchEvent.editStatus(hasEdit: false));
      },
      onCancel: () => context.pop(),
    );
  }

  Widget _buildSearchHistory() {
    return BlocSelector<DiscoverSearchBloc, DiscoverSearchState, List<String>>(
      selector: (state) => state.historys,
      builder: (context, value) {
        return value.isNotEmpty
            ? SearchHistoryWidget(
                historys: value,
                onDelete: () => BlocProvider.of<DiscoverSearchBloc>(context).add(DeleteHistory()),
                onTapItem: (e) {
                  _controller.text = e;
                  BlocProvider.of<DiscoverSearchBloc>(context).add(Search(e));
                },
              )
            : SizedBox.shrink();
      },
    );
  }

  Widget _bulidSearchResults(bool isResults) {
    return BlocSelector<DiscoverSearchBloc, DiscoverSearchState, List<PairListItem>>(
      selector: (state) => state.populars,
      builder: (context, value) {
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
          title: isResults ? context.text.discover_search_results : context.text.discover_search_popular,
          value,
          onRowTap: (row, data) =>
              context.read<InnovationBloc>().add(InnovationEvent.initialize(pairId: data?.pairId ?? "", context: context)),
        );
      },
    );
  }
}
