import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/domain/transfer/entities/coin_chain_item.dart';
import 'package:ignix/domain/transfer/req/transfer_action_type.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/common/shared/ui_show_modal_bottom_sheet.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/widgets/tip_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

typedef CoinChainCallback = void Function(CoinChainItem);

class ProfileChooseNetworkSheet {
  final CoinChainCallback? onTap;

  CoinChainItem? _coinChain;

  ProfileChooseNetworkSheet({
    this.onTap,
  });

  static void show(
    BuildContext context,
    List<CoinChainItem> coinChainList,
    TransferActionType type, {
    CoinChainItem? coinChain,
    CoinChainCallback? onTap,
  }) {
    return ProfileChooseNetworkSheet()._show(
      context,
      coinChainList,
      type,
      coinChain: coinChain,
      onTap: onTap,
    );
  }

  void _show(
    BuildContext context,
    List<CoinChainItem> coinChainList,
    TransferActionType type, {
    CoinChainItem? coinChain,
    CoinChainCallback? onTap,
  }) {
    _coinChain = coinChain;
    return UiShowModalBottomSheet.show(
      context,
      height: context.screenHeight - 92.w,
      title: context.text.profile_transfer_choose_network,
      centerWidget: StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
          return Column(
            children: [
              ...coinChainList.map(
                (item) => _buildWithdrawOption(
                  context,
                  title: item.name ?? "",
                  subtitle: item.name ?? "",
                  isSelected: _coinChain?.id == item.id,
                  onTap: () {
                    setState(() {
                      _coinChain = item;
                    });
                    onTap?.call(item);
                  },
                ),
              ),
              TipWidget(
                  tip: type == TransferActionType.deposit
                      ? context.text.profile_transfer_choose_network_deposit_info
                      : context.text.profile_transfer_choose_network_withdraw_info),
            ],
          );
        },
      ),
    );
  }

  Widget _buildWithdrawOption(
    BuildContext context, {
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0,
      shadowColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: isSelected ? context.colorScheme.primary : context.themeColors.line,
          width: 1.w,
        ),
        borderRadius: BorderRadius.circular(8.w),
      ),
      margin: EdgeInsets.only(bottom: 16.w),
      child: ListTile(
        minVerticalPadding: 0,
        contentPadding: EdgeInsets.only(left: 12.w, right: 12.w, top: 0),
        title: SizedBox(
          height: 30.w,
          child: UiText.text(
            title,
            context.colorScheme.onPrimary,
            14.sp,
            fontWeight: FontWeight.w500,
            textAlign: TextAlign.start,
          ),
        ),
        subtitle: UiText.text(
          subtitle,
          context.colorScheme.onSecondary,
          12.sp,
          maxLines: 5,
          fontWeight: FontWeight.w400,
          textAlign: TextAlign.start,
        ),
        trailing: isSelected
            ? Assets.images_icons_ic_selected.svg(
                width: 20.w,
                height: 20.w,
              )
            : null,
        onTap: onTap,
      ),
    );
  }
}
