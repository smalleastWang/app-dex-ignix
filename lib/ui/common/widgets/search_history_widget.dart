import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchHistoryWidget extends StatelessWidget {
  final List<String> historys;
  final VoidCallback? onDelete;
  final ValueChanged<String>? onTapItem;

  const SearchHistoryWidget({
    super.key,
    required this.historys,
    this.onDelete,
    this.onTapItem,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            UiText.text(
              context.text.search_history,
              context.colorScheme.onPrimary,
              14.sp,
              fontWeight: FontWeight.w600,
            ),
            Spacer(),
            IconButton(
              icon: Icon(
                Icons.delete,
                size: 20.w,
              ),
              onPressed: onDelete,
            ),
          ],
        ),
        UiSizeBox.gapVertical(8.w),
        Wrap(
          spacing: 12.w,
          runSpacing: 12.w,
          children: historys
              .map((e) => InkWell(
                    onTap: () {
                      onTapItem?.call(e);
                    },
                    child: _buildHistoryChip(context, e),
                  ))
              .toList(),
        ),
        UiSizeBox.gapVertical(8.w),
      ],
    );
  }

  Widget _buildHistoryChip(BuildContext context, String text) {
    return SizedBox(
      height: 24.w,
      child: Chip(
        // avatar: CircleAvatar(child: Text('A')),
        label: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: 40.w,
          ),
          child: Container(
            height: 24.w,
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                UiText.text(
                  text,
                  context.colorScheme.onPrimary,
                  12.sp,
                  fontWeight: FontWeight.w500,
                ),
                // UiSizeBox.gapVertical(4.w),
              ],
            ),
          ),
        ),
        visualDensity: VisualDensity.compact,
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        elevation: 0,
        labelPadding: EdgeInsets.zero,
        padding: EdgeInsets.only(top: 0, bottom: 8.w),
        backgroundColor: context.colorScheme.secondary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.w),
        ),
        side: BorderSide(color: context.colorScheme.secondary, width: 1.w),
      ),
    );
  }
}
