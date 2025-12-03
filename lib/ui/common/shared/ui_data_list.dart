import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/core/utils/order_way_utils.dart';
import 'package:ignix/core/utils/position_mode_utils.dart';
import 'package:ignix/domain/pool/entities/pair_list_item.dart';
import 'package:ignix/domain/public/entities/pair_profit_item.dart';
import 'package:ignix/domain/public/entities/public_rank_account_item.dart';
import 'package:ignix/domain/public/entities/public_rank_contest_item.dart';
import 'package:ignix/domain/public/entities/public_rank_position_item.dart';
import 'package:ignix/domain/public/entities/public_rank_rebate_item.dart';
import 'package:ignix/domain/public/entities/public_rank_trade_item.dart';
import 'package:ignix/domain/public/entities/public_trade_item.dart';
import 'package:ignix/domain/transfer/entities/public_coin_item.dart';
import 'package:ignix/domain/user/entities/assets_record_by_actions_item.dart';
import 'package:ignix/domain/user/entities/assets_record_item.dart';
import 'package:ignix/domain/user/entities/invitee_list_item.dart';
import 'package:ignix/domain/user/entities/invitee_list_item_v3.dart';
import 'package:ignix/domain/user/entities/rebate_list_item.dart';
import 'package:ignix/domain/user/entities/rebate_list_item_v3.dart';
import 'package:ignix/domain/user/entities/user_assets.dart';
import 'package:ignix/service/coin_service.dart';
import 'package:ignix/ui/common/shared/ui_layer_date_cell.dart';
import 'package:ignix/ui/common/utils/string_utils.dart';
import 'package:ignix/ui/common/widgets/price_text.dart';
import 'package:ignix/ui/profile/bloc/profile_state.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:flex_grid/flex_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

typedef RowTapCallback<T> = void Function(int, T);
typedef ItemTapCallback<T> = void Function(int, int, T);
typedef ElementTapCallback<T> = void Function(int, int, T);

class SurfDataRow extends FlexGridRow {
  final List<Widget> list;
  final Object object;
  final int index;

  SurfDataRow(this.list, this.object, this.index);

  @override
  List<Widget> get columns => list;
}

class SurfData<T> extends LoadingBase<SurfDataRow> {
  final BuildContext context;

  final List<T> list;

  final List<String>? titles;

  final List<SurfDataRow> _rows = [];

  final double? width;

  final List<double>? widths;

  final ItemTapCallback? onItemTap;

  final ElementTapCallback? onElementTap;

  @override
  List<SurfDataRow> get rows => _rows;

  SurfData({
    required this.context,
    required this.list,
    this.titles,
    this.width,
    this.widths,
    this.onItemTap,
    this.onElementTap,
  }) {
    loadData();
  }

  Future<void> loadData() async {
    int i = 0;
    for (var item in list) {
      i++;
      if (item is PairListItem) {
        _rows.add(SurfDataRow([
          UiLayerDateCell.layerPairOfDataCell(
            context,
            logo: item.baseTokenLogo,
            title: item.quoteToken != null ? "${item.baseToken}/${item.quoteToken}" : item.baseToken,
            subTitle: item.volume24h.formatted$2,
            leverage: "${item.maxLeverage}".formattedEndX,
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            pairId: item.pairId,
            pairTitle: item.price,
            priceTitleMode: PriceMode.price,
            titleFontSize: 12.sp,
            titleFontWeight: FontWeight.w600,
            mainAxisAlignment: MainAxisAlignment.end,
          ),
          UiLayerDateCell.layerPair24hChangeOfDataCell(context, item.c.formattedOfPercent),
        ], item, i));
      } else if (item is PublicTradeItem) {
        _rows.add(SurfDataRow([
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: "${item.userName}",
            titleWidth: widths != null ? widths![0] : null,
            onLogoTap: () => onElementTap?.call(i, 0, item),
          ),
          UiLayerDateCell.layerPairLogoOfDataCell(
            context,
            logo: item.pairLogo,
            coinName: item.symbol,
            orderWay: OrderWayUtils.convert(item.orderWay),
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: item.donePnlUsd.formattedAdd,
            subTitle: item.donePnlUsd.calculatePnlPercentage(item.doneVolUsd),
            titleWidth: widths?[2],
            subTitleWidth: widths?[2],
            mainAxisAlignment: MainAxisAlignment.end,
          ),
        ], item, i));
      } else if (item is UserAssetsItem) {
        final config = getIt<CoinService>().getCoinByCode(item.coinCode ?? "");
        _rows.add(SurfDataRow([
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            logo: item.coinSubInfo?.logo,
            title: item.coinName,
            subTitle: config?.tokenName,
            logoSize: 24.w,
            titleFontSize: 12.sp,
            titleFontWeight: FontWeight.w600,
            subTitleFontSize: 10.sp,
            subTitleFontWeight: FontWeight.w500,
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            pairId: item.coinCode,
            pairTitle: item.availableBalance,
            priceTitleMode: PriceMode.balance,
            titleFontSize: 12.sp,
            titleFontWeight: FontWeight.w600,
            titleFontColor: context.colorScheme.onPrimary,
            pairSubTitle: NumberUtils.multiply(item.coinSubInfo?.price ?? "0", item.availableBalance ?? "0"),
            pairSubTitleMode: PriceMode.price,
            subTitleFontSize: 10.sp,
            subTitleFontWeight: FontWeight.w500,
            subTitleFontColor: context.colorScheme.onPrimary,
            subTitleNeedDollarSymbol: true,
            mainAxisAlignment: MainAxisAlignment.end,
            titleWidth: widths?[1],
            subTitleWidth: widths?[1],
          ),
        ], item, i));
      } else if (item is AssetsRecordItem) {
        _rows.add(SurfDataRow([
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: item.coinName,
            titleFontWeight: FontWeight.w600,
            subTitle: item.createdAt.formatIsoDate,
            subTitleFontWeight: FontWeight.w400,
            titleWidth: widths?[0],
            subTitleWidth: widths?[0],
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            pairId: item.coinCode,
            pairTitle: item.amount,
            priceTitleMode: PriceMode.balance,
            subTitle: item.status == 1
                ? "Pending"
                : item.status == 2
                    ? "Completed"
                    : item.status == 3
                        ? "Failed"
                        : item.status == 4
                            ? "Rejected"
                            : null,
            titleFontWeight: FontWeight.w600,
            titleFontColor: item.status != 2
                ? context.colorScheme.onPrimary
                : item.fromAddress?.isNotEmpty == true
                    ? context.themeColors.priceUp
                    : item.toAddress?.isNotEmpty == true
                        ? context.themeColors.priceDown
                        : context.colorScheme.onPrimary,
            subTitleFontWeight: FontWeight.w400,
            mainAxisAlignment: MainAxisAlignment.end,
            titleWidth: widths?[1],
            subTitleWidth: widths?[1],
          ),
        ], item, i));
      } else if (item is AssetsRecordByActionsItem) {
        _rows.add(SurfDataRow([
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: "${item.accountId}",
            subTitle: getIt<AccountBloc>().state.accountInfo.nickname,
            isCopy: true,
            onCopy: () => Clipboard.setData(ClipboardData(text: "${item.accountId}")),
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: item.coinName,
            subTitle: item.createdAt.formatIsoDate,
            titleFontWeight: FontWeight.w600,
            subTitleFontWeight: FontWeight.w400,
            subTitleWidth: widths?[1],
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            pairId: item.coinCode,
            pairTitle: item.amount,
            priceTitleMode: PriceMode.balance,
            titlePre: item.action == 26
                ? "-"
                : item.action == 27
                    ? "+"
                    : null,
            subTitle: item.status == 1
                ? "Pending"
                : item.status == 2
                    ? "Completed"
                    : item.status == 3
                        ? "Failed"
                        : item.status == 4
                            ? "Rejected"
                            : null,
            titleFontColor: item.status != 2
                ? context.colorScheme.onPrimary
                : item.action == 26
                    ? context.themeColors.priceDown
                    : item.action == 27
                        ? context.themeColors.priceUp
                        : context.colorScheme.onPrimary,
            titleFontWeight: FontWeight.w600,
            subTitleFontWeight: FontWeight.w400,
            mainAxisAlignment: MainAxisAlignment.end,
          ),
        ], item, i));
      } else if (item is PublicCoinItem) {
        _rows.add(SurfDataRow([
          UiLayerDateCell.layerPairOfDataCell(
            context,
            logo: item.logo,
            title: item.tokenSlug,
            subTitle: item.tokenName,
          ),
        ], item, i));
      } else if (item is PublicRankAccountItem) {
        _rows.add(SurfDataRow([
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: "$i",
            titleWidth: widths != null ? widths![0] : null,
            titleFontColor: context.colorScheme.onSecondary,
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: item.userName,
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: item.totalPnl.formattedAdd$,
            mainAxisAlignment: MainAxisAlignment.end,
          ),
        ], item, i));
      } else if (item is PublicRankRebateItem) {
        _rows.add(SurfDataRow([
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: "$i",
            titleWidth: widths != null ? widths![0] : null,
            titleFontColor: context.colorScheme.onSecondary,
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: item.userName,
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: "${item.referralNum}",
            subTitle: titles?[2] ?? "",
            mainAxisAlignment: MainAxisAlignment.end,
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: item.referralRebate.formatted$2And,
            subTitle: titles?[3] ?? "",
            mainAxisAlignment: MainAxisAlignment.end,
          ),
        ], item, i));
      } else if (item is PublicRankTradeItem) {
        _rows.add(SurfDataRow([
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: "$i / ${item.userName}",
            titleWidth: widths != null ? widths![0] : null,
            titleFontColor: context.colorScheme.onSecondary,
          ),
          UiLayerDateCell.layerPairLogoOfDataCell(
            context,
            logo: item.pairLogo,
            coinName: item.symbol,
            orderWay: OrderWayUtils.convert(item.orderWay),
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: item.donePnl.formattedAdd,
            subTitle: item.roe.formattedOfPercent,
            titleWidth: widths != null ? widths![2] : null,
            subTitleWidth: widths != null ? widths![2] : null,
            mainAxisAlignment: MainAxisAlignment.end,
          ),
        ], item, i));
      } else if (item is PublicRankPositionItem) {
        _rows.add(SurfDataRow([
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: "$i",
            titleWidth: widths != null ? widths![0] : null,
            titleFontColor: context.colorScheme.onSecondary,
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: item.userName,
            titleWidth: widths != null ? widths![1] : null,
          ),
          UiLayerDateCell.layerPairLogoOfDataCell(
            context,
            logo: item.pairLogo,
            coinName: item.symbol,
            orderWay: OrderWayUtils.convert(item.side),
            titleWidth: widths != null ? widths![2] : null,
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: item.realizePnlUsd.formattedAdd,
            subTitle: item.roe.formattedOfPercent,
            titleWidth: widths != null ? widths![3] : null,
            subTitleWidth: widths != null ? widths![3] : null,
            mainAxisAlignment: MainAxisAlignment.end,
          ),
        ], item, i));
      } else if (item is PublicRankContestItem) {
        _rows.add(SurfDataRow([
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: "$i / ${item.userName}",
            titleWidth: widths != null ? widths![0] : null,
          ),
          UiLayerDateCell.layerPairLogoOfDataCell(
            context,
            logo: item.pairLogo,
            coinName: item.symbol,
            orderWay: OrderWayUtils.convert(item.side),
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            title: item.realizePnl.formattedAdd,
            subTitle: item.roe.formattedOfPercent,
            titleWidth: widths != null ? widths![2] : null,
            subTitleWidth: widths != null ? widths![2] : null,
            mainAxisAlignment: MainAxisAlignment.end,
          ),
        ], item, i));
      } else if (item is InviteeListItem) {
        _rows.add(SurfDataRow([SizedBox.shrink()], item, i));
      } else if (item is InviteeListItemV3) {
        _rows.add(SurfDataRow([SizedBox.shrink()], item, i));
      } else if (item is RebateListItem) {
        _rows.add(SurfDataRow([SizedBox.shrink()], item, i));
      } else if (item is RebateListItemV3) {
        _rows.add(SurfDataRow([SizedBox.shrink()], item, i));
      } else if (item is PairProfitItem) {
        _rows.add(SurfDataRow([SizedBox.shrink()], item, i));
      } else if (item is PositionItemWrap) {
        _rows.add(SurfDataRow([
          UiLayerDateCell.layerPairOfDataCell(
            context,
            logo: item.position.pairLogo,
            title: "${item.position.symbol}/${item.position.coinName}",
            subTitle: PositionModeUtils.getTextForMode(context, PositionModeUtils.convert(item.position.positionMode)),
            leverage: "${item.position.leverage}".formattedEndX,
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            pairId: item.position.coinCode,
            pairTitle: item.position.holdSize,
            priceTitleMode: PriceMode.balance,
            titleFontWeight: FontWeight.w600,
            titleFontColor: context.colorScheme.onPrimary,
            pairSubTitle: item.position.im,
            pairSubTitleMode: PriceMode.balance,
            subTitleFontWeight: FontWeight.w500,
            subTitleFontColor: context.colorScheme.onSecondary,
            subTitleUnit: item.position.coinName,
            mainAxisAlignment: MainAxisAlignment.end,
          ),
          UiLayerDateCell.layerGeneralOfDataCell(
            context,
            pairId: item.position.coinCode,
            pairTitle: item.pnl,
            priceTitleMode: PriceMode.balance,
            pairSubTitle: item.roi,
            pairSubTitleMode: PriceMode.balance,
            titleWidth: widths != null ? widths![1] : null,
            subTitleWidth: widths != null ? widths![1] : null,
            titleFontColor: null,
            subTitleFontColor: null,
            mainAxisAlignment: MainAxisAlignment.end,
          ),
        ], item, i));
      }
    }
  }
}
