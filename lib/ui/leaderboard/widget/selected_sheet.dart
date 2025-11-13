import 'package:iginx/generated/assets.gen.dart';
import 'package:iginx/ui/common/shared/ui_list_item.dart';
import 'package:iginx/ui/common/shared/ui_show_modal_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SelectedSheet {
  final ValueChanged<String>? onTap;

  String? _selected;

  SelectedSheet({
    this.onTap,
  });

  static void show(
    BuildContext context,
    List<String> list, {
    String? selected,
    ValueChanged<String>? onTap,
  }) {
    return SelectedSheet()._show(
      context,
      list,
      selected: selected,
      onTap: onTap,
    );
  }

  void _show(
    BuildContext context,
    List<String> list, {
    String? selected,
    ValueChanged<String>? onTap,
  }) {
    _selected = selected;

    final length = list.length - 1;

    return UiShowModalBottomSheet.show(
      context,
      height: 209.w,
      centerWidget: StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
          return Column(
            children: list
                .asMap()
                .entries
                .map(
                  (item) => UiListItem.listItem(
                  context,
                    title: item.value,
                    trailingSvg:
                        _selected == item.value ? Assets.images_icons_ic_selected : Assets.images_icons_ic_unselected,
                    hiddenLine: length == item.key,
                    onTap: () {
                      setState(() {
                        _selected = item.value;
                      });
                      onTap?.call(item.value);
                      context.pop();
                    },
                  ),
                )
                .toList(),
          );
        },
      ),
    );
  }
}
