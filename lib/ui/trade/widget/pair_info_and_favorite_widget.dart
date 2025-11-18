import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/core/extensions/image_ext.dart';
import 'package:ignix/core/extensions/string_ext.dart';
import 'package:ignix/core/utils/number_utils.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/widgets/number_text_field/number_input_formatters.dart';
import 'package:ignix/ui/settings/bloc/account_bloc.dart';
import 'package:ignix/ui/settings/bloc/account_state.dart';
import 'package:ignix/ui/trade/bloc/trade_bloc.dart';
import 'package:ignix/ui/trade/bloc/trade_event.dart';
import 'package:ignix/ui/trade/bloc/trade_state.dart';
import 'package:ignix/ui/trade/bottomsheet/pair_selector/pair_selector_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PairInfoAndFavoriteWidget extends StatefulWidget {
  const PairInfoAndFavoriteWidget({super.key});

  @override
  State<StatefulWidget> createState() => _PairInfoAndFavoriteWidgetState();
}

class _PairInfoAndFavoriteWidgetState extends State<PairInfoAndFavoriteWidget> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TradeBloc, TradeState>(
      builder: (context, state) {
        return BlocSelector<AccountBloc, AccountState, bool>(
          selector: (state) => state.isLogin,
          builder: (context, isLogin) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      final selectedPairId = await PairSelectorBottomSheet.show(context);
                      if (selectedPairId != null && context.mounted) {
                        context.read<TradeBloc>().add(
                              TradeEvent.initialize(selectedPairId),
                            );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      foregroundColor: Colors.transparent,
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                    ),
                    child: Row(
                      children: [
                        (state.uiNeedShowParams?.pairInfo?.baseTokenLogo)
                            .toImage(width: 24.w, height: 24.w, isCircle: true),
                        UiSizeBox.gapHorizontal(8.w),
                        "${state.uiNeedShowParams?.pairInfo?.baseToken ?? "--"}/${state.uiNeedShowParams?.pairInfo?.quoteToken ?? "--"}"
                            .toText2(context.ts.labelValue.sp14.w600.style),
                        Assets.images_icons_ic_trade_arrow_down.svg(
                          width: 24.w,
                          height: 24.w,
                          colorFilter: ColorFilter.mode(
                            context.themeColors.icon,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Spacer(),
                  ElevatedButton(
                    onPressed: () {
                      context.read<TradeBloc>().add(TradeEvent.changeFavState());
                    },
                    style: ElevatedButton.styleFrom(
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      foregroundColor: Colors.transparent,
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                    ),
                    child: (state.uiNeedShowParams?.pairInfo?.isFav == true
                            ? Assets.images_icons_ic_favorite
                            : Assets.images_icons_ic_unfavorite)
                        .svg(
                      width: 20.w,
                      height: 20.w,
                      colorFilter: ColorFilter.mode(
                        context.themeColors.icon,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
