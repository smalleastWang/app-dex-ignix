import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/extensions/context_ext.dart';
import 'package:iginx/domain/transfer/entities/public_coin_item.dart';
import 'package:iginx/domain/transfer/req/transfer_action_type.dart';
import 'package:iginx/domain/user/entities/user_assets.dart';
import 'package:iginx/service/user_assets_service.dart';
import 'package:iginx/ui/common/shared/ui_data_table.dart';
import 'package:iginx/ui/common/shared/ui_size.dart';
import 'package:iginx/ui/common/shared/ui_size_box.dart';
import 'package:iginx/ui/common/widgets/search_field_widget.dart';
import 'package:iginx/ui/common/widgets/search_history_widget.dart';
import 'package:iginx/ui/profile_search/bloc/profile_search_bloc.dart';
import 'package:iginx/ui/profile_search/bloc/profile_search_event.dart';
import 'package:iginx/ui/profile_search/bloc/profile_search_state.dart';
import 'package:iginx/ui/routes/app_routes.dart';
import 'package:iginx/ui/settings/bloc/account_bloc.dart';
import 'package:iginx/ui/settings/bloc/account_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProfileSearchScreen extends StatefulWidget {
  final TransferActionType type;

  const ProfileSearchScreen({required this.type, super.key});

  @override
  State<ProfileSearchScreen> createState() => _ProfileSearchScreenState();
}

class _ProfileSearchScreenState extends State<ProfileSearchScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProfileSearchBloc>()
        ..add(
          ProfileSearchEvent.initialize(
            type: widget.type,
            userAssets: getIt<UserAssetsService>().getUserAssets(),
          ),
        ),
      child: BlocBuilder<ProfileSearchBloc, ProfileSearchState>(
        builder: (context, state) {
          return BlocListener<AccountBloc, AccountState>(
            listener: (context, state) {
              context.read<ProfileSearchBloc>().add(ProfileSearchEvent.updateUserAssets(userAssets: state.userAssets));
            },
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
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSearchHistory(),
                      UiSizeBox.gapVertical(33.w),
                      if (widget.type == TransferActionType.deposit) ...[
                        _bulidSearchResultsOfTrending(),
                        _buildTrendingSearches(),
                      ],
                      if (widget.type != TransferActionType.deposit) ...[
                        _bulidSearchResultsOfCoinList(),
                        _buildCoinListSearches(),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return SearchFieldWidget(
      controller: _controller,
      hint: context.text.profile_transfer_search_coins,
      onChange: (key) => BlocProvider.of<ProfileSearchBloc>(context).add(Search(key)),
      onEditingComplete: () {
        FocusScope.of(context).unfocus();
        BlocProvider.of<ProfileSearchBloc>(context).add(EditStatus(hasEdit: false));
      },
      onCancel: () => context.pop(),
    );
  }

  Widget _buildSearchHistory() {
    return BlocSelector<ProfileSearchBloc, ProfileSearchState, List<String>>(
      selector: (state) => state.historys,
      builder: (context, value) {
        return value.isNotEmpty
            ? SearchHistoryWidget(
                historys: value,
                onDelete: () => BlocProvider.of<ProfileSearchBloc>(context).add(DeleteHistory()),
                onTapItem: (e) {
                  _controller.text = e;
                  BlocProvider.of<ProfileSearchBloc>(context).add(Search(e));
                },
              )
            : SizedBox.shrink();
      },
    );
  }

  Widget _buildTrendingSearches() {
    return BlocSelector<ProfileSearchBloc, ProfileSearchState, bool>(
      selector: (state) => state.hasEdit,
      builder: (context, hasEdit) {
        return Visibility(
          visible: !hasEdit,
          child: Expanded(
            child: BlocSelector<ProfileSearchBloc, ProfileSearchState, List<PublicCoinItem>>(
              selector: (state) => state.trending,
              builder: (context, rows) {
                return UiDataTable.dataTable2<PublicCoinItem>(
                  context,
                  title: context.text.profile_transfer_trending,
                  [context.text.profile_transfer_name],
                  rows,
                  onRowTap: (row, data) => ProfileDepositScreenRoute(
                    coinCode: data?.coinCode ?? "",
                  ).push(context),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _bulidSearchResultsOfTrending() {
    return BlocSelector<ProfileSearchBloc, ProfileSearchState, bool>(
      selector: (state) => state.hasEdit,
      builder: (context, hasEdit) {
        return Visibility(
          visible: hasEdit,
          child: Expanded(
            child: BlocSelector<ProfileSearchBloc, ProfileSearchState, List<PublicCoinItem>>(
              selector: (state) => state.resultsOfTrending,
              builder: (context, rows) {
                return UiDataTable.dataTable2<PublicCoinItem>(
                  context,
                  title: context.text.profile_transfer_search_results,
                  [context.text.profile_transfer_name],
                  rows,
                  onRowTap: (row, data) => ProfileDepositScreenRoute(
                    coinCode: data?.coinCode ?? "",
                  ).push(context),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildCoinListSearches() {
    return BlocSelector<ProfileSearchBloc, ProfileSearchState, bool>(
      selector: (state) => state.hasEdit,
      builder: (context, hasEdit) {
        return Visibility(
          visible: !hasEdit,
          child: Expanded(
            child: BlocSelector<ProfileSearchBloc, ProfileSearchState, List<UserAssetsItem>>(
              selector: (state) => state.userAssets,
              builder: (context, rows) {
                return UiDataTable.dataTable2(
                  context,
                  title: context.text.profile_transfer_search_coins,
                  [
                    context.text.profile_transfer_name,
                    context.text.amount_usd_value,
                  ],
                  rows,
                  onRowTap: (row, data) {
                    if (widget.type == TransferActionType.withdraw) {
                      ProfileWithdrawScreenRoute(
                        coinCode: data?.coinCode ?? "",
                      ).push(context);
                    } else {
                      ProfileWithdrawInternalScreenRoute(
                        coinCode: data?.coinCode ?? "",
                      ).push(context);
                    }
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _bulidSearchResultsOfCoinList() {
    return BlocSelector<ProfileSearchBloc, ProfileSearchState, bool>(
      selector: (state) => state.hasEdit,
      builder: (context, hasEdit) {
        return Visibility(
          visible: hasEdit,
          child: Expanded(
            child: BlocSelector<ProfileSearchBloc, ProfileSearchState, List<UserAssetsItem>>(
              selector: (state) => state.resultsOfUserAssets,
              builder: (context, rows) {
                return UiDataTable.dataTable2<UserAssetsItem>(
                  context,
                  title: context.text.profile_transfer_search_results,
                  [
                    context.text.profile_transfer_name,
                    context.text.amount_usd_value,
                  ],
                  rows,
                  onRowTap: (row, data) {
                    if (widget.type == TransferActionType.withdraw) {
                      ProfileWithdrawScreenRoute(
                        coinCode: data?.coinCode ?? "",
                      ).push(context);
                    } else {
                      ProfileWithdrawInternalScreenRoute(
                        coinCode: data?.coinCode ?? "",
                      ).push(context);
                    }
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }
}
