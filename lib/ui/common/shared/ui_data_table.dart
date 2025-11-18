import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/ui/common/shared/ui_data_list.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:ignix/ui/common/widgets/empty_data_widget.dart';
import 'package:ignix/ui/trade/dialog/roi_calculator_dialog.dart';
import 'package:flex_grid/flex_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UiDataTable {
  UiDataTable._();

  static Widget dataTable2<T>(
    BuildContext context,
    List<String> columns,
    List<T> list, {
    List<double>? widths,
    List<Alignment>? titleAlignment,
    String? title,
    double? titleSize,
    @Deprecated("use onRowTap") void Function(T?)? onTap,
    RowTapCallback? onRowTap,
    ItemTapCallback? onItemTap,
    ElementTapCallback? onElementTap,
    int isHeadTip = -1,
    bool isHiddenHead = false,
    int? skipNum,
    RowBuilder? rowBuilder,
  }) {
    if (widths == null && columns.length == 3) {
      widths = [
        context.show4Width * 2 - 22.w,
        context.show4Width + 22.w,
        context.show4Width,
      ];
    } else if (widths == null && columns.length == 2) {
      widths = [
        context.show2Width + 40.w,
        context.show2Width - 40.w,
      ];
    } else if (widths == null && columns.length == 1) {
      widths = [
        context.screenWidth - 32.w,
      ];
    }

    SurfData source = SurfData(
      context: context,
      list: list,
      titles: columns,
      width: context.screenWidth - 32.w,
      widths: widths,
      onItemTap: onItemTap,
      onElementTap: onElementTap,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          UiText.text(
            title,
            context.colorScheme.onPrimary,
            titleSize ?? 14.sp,
            fontWeight: FontWeight.w600,
          ),
          UiSizeBox.gapVertical(8.w),
        ],
        Expanded(child: LayoutBuilder(
          builder: (BuildContext b, BoxConstraints boxConstraints) {
            return FlexGrid<SurfDataRow>(
              widthColumns: widths,
              cellStyleBuilder: (BuildContext context, SurfDataRow data, int row) {
                if (skipNum != null && row < skipNum) return CellStyle(height: 0);
                return CellStyle(height: 52.w);
              },
              headerStyle: CellStyle(height: (isHiddenHead ? 0 : 30.w)),
              columnsCount: columns.length,
              horizontalPhysics: const ClampingScrollPhysics(),
              physics: const AlwaysScrollableScrollPhysics(),
              link: true,
              rowBuilder: rowBuilder,
              cellBuilder: (BuildContext context, SurfDataRow data, int row, int column) {
                if (skipNum != null && row < skipNum) return SizedBox.shrink();
                return InkWell(
                  onTap: () {
                    onTap != null ? onTap(data.object as T) : null;
                    onRowTap != null ? onRowTap(data.index, data.object as T) : null;
                  },
                  child: data.columns[column],
                );
              },
              headerBuilder: (BuildContext context, int index) {
                return isHiddenHead
                    ? SizedBox.shrink()
                    : Container(
                        alignment: titleAlignment != null
                            ? titleAlignment[index]
                            : columns.length == 1
                                ? Alignment.centerLeft
                                : columns.length == index + 1
                                    ? Alignment.centerRight
                                    : Alignment.centerLeft,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (isHeadTip == index) ...[
                              InkWell(
                                onTap: () => RoiCalculatorDialog.show(context, coinName: "BTC", symbolName: "USDT"),
                                child: context.themeImgStyles.tipSvg.svg(
                                  fit: BoxFit.contain,
                                  width: 16.w,
                                  height: 16.w,
                                ),
                              ),
                              UiSizeBox.gapHorizontal(4.w),
                            ],
                            UiText.text(
                              columns[index],
                              context.colorScheme.onSecondary,
                              10.sp,
                              fontWeight: FontWeight.w500,
                              height: 1.3,
                              maxLines: 2,
                            ),
                          ],
                        ),
                      );
              },
              emplyBuilder: (BuildContext context) => EmptyDataWidget(),
              source: source,
            );
          },
        )),
      ],
    );
  }
}
