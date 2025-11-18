import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/widgets/search_field_widget.dart';
import 'package:ignix/ui/discover/bloc/discover/discover_bloc.dart';
import 'package:ignix/ui/discover/bloc/discover/discover_event.dart';
import 'package:ignix/ui/discover/bloc/discover/discover_state.dart';
import 'package:ignix/ui/discover/widget/pairs_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class PairSelectorBottomSheet extends StatefulWidget {
  static Future<String?> show(BuildContext context) {
    final bloc = getIt<DiscoverBloc>();
    return UiBottomSheet.showBottomSheet<String?>(
      context: context,
      isUnfocus: false,
      maxHeightFactor: 0.80,
      child: BlocProvider(
        create: (_) => bloc..add(DiscoverEvent.initialize()),
        child: PairSelectorBottomSheet(),
      ),
    );
  }

  const PairSelectorBottomSheet({
    super.key});

  @override
  State<StatefulWidget> createState() => _PairSelectorBottomSheetState();
}

class _PairSelectorBottomSheetState extends State<PairSelectorBottomSheet> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      bottom: false,
      child: Column(
        children: [
          SearchFieldWidget(
            controller: _controller,
            hint: context.text.trade_pair_selector_hint_search_pairs,
            onChange: (key) => BlocProvider.of<DiscoverBloc>(context).add(DiscoverEvent.searchTermChanged(key)),
            onEditingComplete: () {
              FocusScope.of(context).unfocus();
            },
            onCancel: () {
              FocusScope.of(context).unfocus();
              context.pop();
            },
          ),
          UiSizeBox.gapVertical(16.w),
          Expanded(
            child: BlocBuilder<DiscoverBloc, DiscoverState>(
              builder: (context, state) {
                return PairsWidget(
                  isSheet: true,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
