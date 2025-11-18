import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/colors.gen.dart';
import 'package:ignix/ui/common/shared/ui_size_box.dart';
import 'package:ignix/ui/common/shared/ui_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchFieldWidget extends StatelessWidget {
  final bool? enabled;
  final String hint;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final VoidCallback? onEditingComplete;
  final ValueChanged<String>? onChange;
  final bool? isCancel;
  final VoidCallback? onCancel;

  const SearchFieldWidget({
    super.key,
    this.enabled,
    required this.onChange,
    required this.hint,
    this.suffixIcon,
    this.controller,
    this.onEditingComplete,
    this.isCancel,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36.w,
      width: double.infinity,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              enabled: enabled,
              controller: controller,
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                filled: true,
                fillColor: context.colorScheme.secondary,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.w),
                  borderSide: BorderSide(color: context.colorScheme.secondary),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.w),
                  borderSide: BorderSide(color: context.colorScheme.primary),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.w),
                  borderSide: BorderSide(color: ColorName.red),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.w),
                  borderSide: BorderSide(color: context.colorScheme.secondary),
                ),
                hintText: hint,
                hintStyle: UiText.textStyle(
                  context.colorScheme.onSecondary,
                  12.sp,
                  fontWeight: FontWeight.w500,
                ),
                suffixIcon: suffixIcon,
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
                prefixIconConstraints: BoxConstraints(maxWidth: 32.w),
                prefixIcon: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    UiSizeBox.gapHorizontal(12.w),
                    Icon(
                      size: 16.w,
                      Icons.search,
                      color: context.colorScheme.onSecondary,
                    ),
                    UiSizeBox.gapHorizontal(4.w),
                  ],
                ),
              ),
              style: UiText.textStyle(context.colorScheme.onPrimary, 12.sp),
              maxLines: 1,
              onChanged: onChange,
              onEditingComplete: onEditingComplete,
            ),
          ),
          InkWell(
            onTap: () {
              FocusScope.of(context).unfocus();
              onCancel?.call();
            },
            child: Container(
              padding: EdgeInsets.only(left: 16.w),
              child: UiText.text(
                context.text.cancel,
                context.colorScheme.onPrimary,
                12.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
